From: "compguy284" <compguy284@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium: init at 0.20.3
Date: Sat, 15 Aug 2026 09:10:55 +0000
Message-ID: <498572.c5301538264@nixpkgs.nixlore.dev>
In-Reply-To: <498572@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572#issuecomment-5301538264
X-GitHub-Login: compguy284
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried this branch at `a2799ac` on x86_64-linux. Hit one hard failure and one cosmetic issue.

### 1. `patchPhase` fails: the chromium 151 histograms backport is applied twice

`common.nix` backports CL 8019063 for `versionRange "151" "152"`:

```nix
      (fetchpatch {
        name = "chromium-151-backport-don't-depends-on-histograms.xml-if-it-is-not-git-checkout.patch";
        # https://chromium-review.googlesource.com/c/chromium/src/+/8019063
        url = "https://chromium.googlesource.com/chromium/src/+/27f8690db999f6e56f0af7a9ea3d28a019ed72ca^!?format=TEXT";
```

helium 0.15.3 ships that same commit (`27f8690db999f6e56f0af7a9ea3d28a019ed72ca`) as `patches/upstream-fixes/fix-non-git-gclient.patch`. Both rewrite the same hunk of `tools/metrics/BUILD.gn`, so the second application fails:

```
applying patch /nix/store/...-chromium-151-backport-don-t-depends-on-histograms.xml-if-it-is-not-git-checkout.patch
patching file tools/metrics/BUILD.gn
...
INFO: Applying patches from /nix/store/...-helium-0.15.3/patches
INFO: * Applying missing-dependencies.patch (1/308)
INFO: * Applying fix-non-git-gclient.patch (2/308)
patching file tools/metrics/BUILD.gn
Reversed (or previously applied) patch detected!  Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tools/metrics/BUILD.gn.rej
...
subprocess.CalledProcessError: Command '['/nix/store/...-patch-2.8/bin/patch', '-p1', '--ignore-whitespace', '-i', '/nix/store/...-helium-0.15.3/patches/upstream-fixes/fix-non-git-gclient.patch', '-d', '.', '--no-backup-if-mismatch', '--forward']' returned non-zero exit status 1.
```

`utils/patches.py` invokes `patch --forward`, which exits 1 on an already-applied patch instead of 0, so the whole build aborts rather than skipping.

Gating nixpkgs' copy on the variant is enough, since helium's own patch set already carries the change:

```diff
-    ++ lib.optionals (versionRange "151" "152") [
+    ++ lib.optionals (versionRange "151" "152" && variant != "helium") [
```

With only that change, `helium` 151.0.7922.108 builds and runs here.

### 2. `@HELIUM_PLATFORM@` is left unsubstituted in the version string

```
$ result/bin/helium --version
Helium 0.15.3.@HELIUM_PLATFORM@ (Chromium 151.0.7922.108)
```

`utils/helium_version.py` only emits `HELIUM_PLATFORM` when `--platform-tree` is passed:

```python
    if platform_tree is not None:
        version_paths["HELIUM_PLATFORM"] = platform_tree / "revision.txt"
```

but `common.nix` calls it without one:

```nix
        ${ungoogler}/utils/helium_version.py --tree ${ungoogler} --chromium-tree .
```

helium-linux is already fetched for the helium variant and has `revision.txt` at its root, so `--platform-tree ${helium-linux}` should fill it in (the source derivation in `variants/helium` currently only copies `patches/helium/linux/*` out of it).

Built on x86_64-linux.
