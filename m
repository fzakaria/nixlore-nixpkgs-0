From: "dtvillafana" <dtvillafana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Proton VPN: update Linux and Darwin packages
Date: Thu, 29 Oct 2026 17:18:53 +0000
Message-ID: <551532.c6503529782@nixpkgs.nixlore.dev>
In-Reply-To: <551532@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532#issuecomment-6503529782
X-GitHub-Login: dtvillafana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Review rerun with #580551 included

The unrelated `dnspython` blocker is resolved by #580551. I reran `nixpkgs-review` on the previously evaluated PR merge snapshot `7043ff41bb11bee93e6983644d3f790f6fcd4112`, with the exact fix commit `904d6509f33eb000ec6afb419d2ead4468ee9140` cherry-picked in an isolated worktree (local commit `02b160e583d52857a28be0a0e32a888e297d2f06`). The direct `--include-pr` attempt hit a shallow-history Git merge error, hence the local revision review.

**All six selected packages built on `x86_64-linux`:**

- `proton-vpn`
- `proton-vpn-cli`
- `python313Packages.proton-vpn-api-core`
- `python313Packages.proton-vpn-daemon`
- `python314Packages.proton-vpn-api-core`
- `python314Packages.proton-vpn-daemon`

Command (from that isolated worktree):

```console
nixpkgs-review rev HEAD --branch 7043ff41bb11bee93e6983644d3f790f6fcd4112 -p proton-vpn -p proton-vpn-cli -p python313Packages.proton-vpn-api-core -p python313Packages.proton-vpn-daemon -p python314Packages.proton-vpn-api-core -p python314Packages.proton-vpn-daemon --tests --no-shell --print-result
```

**The NixOS VM test did not run: it failed evaluation**, despite the six package builds succeeding:

```text
while evaluating the attribute `proton-vpn.tests.proton-vpn`
while evaluating the option `nodes.machine.programs.proton-vpn.gui.package`
error: function 'anonymous lambda' called with unexpected argument 'withSplitTunneling'
.../pkgs/by-name/pr/proton-vpn/package.nix:1:1
```

`nixos/modules/programs/proton-vpn.nix` calls `pkgs.proton-vpn.override { withSplitTunneling = ...; }`, but the top-level `pkgs/by-name/pr/proton-vpn/package.nix` wrapper accepts only `lib`, `stdenv`, and `callPackage`. The new argument is accepted by `linux.nix`, not forwarded by the wrapper. This is a separate test-evaluation blocker in the Proton VPN changes, not the dependency mismatch addressed by #580551. The six successful builds should not be read as a passing VM test.

### Update: tested wrapper patch — VM test passes

The evaluation failure above is resolved by forwarding `withSplitTunneling` through `pkgs/by-name/pr/proton-vpn/package.nix` to `linux.nix`. Suggested patch:

```diff
diff --git a/pkgs/by-name/pr/proton-vpn/package.nix b/pkgs/by-name/pr/proton-vpn/package.nix
index eede75a25..f2ec694b5 100644
--- a/pkgs/by-name/pr/proton-vpn/package.nix
+++ b/pkgs/by-name/pr/proton-vpn/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   callPackage,
+  withSplitTunneling ? false,
 }:
 let
   meta = {
@@ -18,4 +19,6 @@ in
 if stdenv.hostPlatform.isDarwin then
   callPackage ./darwin.nix { inherit meta; }
 else
-  callPackage ./linux.nix { inherit meta; }
+  callPackage ./linux.nix {
+    inherit meta withSplitTunneling;
+  }
```

Tested locally on the same isolated snapshot with #580551 included, with this wrapper patch as the only additional change:

```console
nix-build . -A nixosTests.proton-vpn --no-out-link --keep-going
```

**The complete NixOS VM test passed on `x86_64-linux`**, including GUI-only installation, NetworkManager plugin registration, the split-tunneling daemon/system-bus policy, backend discovery as an ordinary user, and CLI-only installation/`protonvpn --help`.

Test output: `/nix/store/9nq6h4ddnn8zf31gdjvphl440f7616vv-vm-test-run-proton-vpn`.

`nix-instantiate . -A proton-vpn` still produces exactly the previously successful default derivation, `/nix/store/34rs3sphddwvg9yr8491shhxf2xyhr8m-proton-vpn-4.18.8.drv`. The default remains `withSplitTunneling = false`, and the Darwin branch is untouched (not runtime-tested). The VM build also built the split-tunneling-enabled GUI variant successfully. Formatting and `git diff --check` passed.
