From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-install: make channel environment a bit more sanely-shaped
Date: Tue, 05 May 2026 21:37:43 +0000
Message-ID: <517033.patch.a6a89ef9fb10@nixpkgs.nixlore.dev>
In-Reply-To: <517033@nixpkgs.nixlore.dev>
References: <517033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517033/commits/a6a89ef9fb10513c2751eae13c08270e92736516
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using `--set`, `nix-env` puts a literal `nixos` folder
in `/nix/var/nix/profiles/per-user/root/channels`, which isn't what `nix-channel` expects.

For stupid reasons [0], if one does `nix-channel --add ... foo && nix-channel --update foo`
as soon as installing NixOS, but *before* running an update including the `nixos` channel,
the update will fail. Using `nix-env --install` instead of `nix-env --set` gives us what
we want (and we use `--remove-all` just to keep parity with `--set`).

[0]: `nix-channel` tries to rebuild the environment every time, as well
as expects channel names within said environment to always be symlinks:
https://git.lix.systems/lix-project/lix/src/commit/010d0629261248ad846f9f12b356053514e464eb/lix/legacy/nix-channel.cc#L120
---
 nixos/tests/installer.nix                      | 5 +++++
 pkgs/by-name/ni/nixos-install/nixos-install.sh | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index b97f45739f7e..910fffdf9337 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -264,6 +264,11 @@ let
           target.succeed("nix-env -iA nixos.procps >&2")
           assert ".nix-profile" in target.succeed("type -tP ps | tee /dev/stderr")
 
+          # This test is a bit hacky, and relies on `zzz` being lower in the alphabet
+          # than `nixos`, the only other channel we have.
+          target.succeed("nix-channel --add http://example.com zzz")
+          assert "Invalid argument" not in target.execute("nix-channel --update zzz")[1]
+
       with subtest(
           "Check that the daemon works, and that non-root users can run builds "
           "(this will build a new profile generation through the daemon)"
diff --git a/pkgs/by-name/ni/nixos-install/nixos-install.sh b/pkgs/by-name/ni/nixos-install/nixos-install.sh
index 18e634abdcc8..5ae943a8a4bb 100755
--- a/pkgs/by-name/ni/nixos-install/nixos-install.sh
+++ b/pkgs/by-name/ni/nixos-install/nixos-install.sh
@@ -255,7 +255,7 @@ if [[ -z $noChannelCopy ]]; then
         echo "copying channel..."
         mkdir -p "$mountPoint"/nix/var/nix/profiles/per-user/root
         nix-env --store "$mountPoint" "${extraBuildFlags[@]}" --extra-substituters "$sub" \
-                -p "$mountPoint"/nix/var/nix/profiles/per-user/root/channels --set "$channelPath" --quiet \
+                -p "$mountPoint"/nix/var/nix/profiles/per-user/root/channels --remove-all --install "$channelPath" --quiet \
                 "${verbosity[@]}"
         install -m 0700 -d "$mountPoint"/root/.nix-defexpr
         ln -sfn /nix/var/nix/profiles/per-user/root/channels "$mountPoint"/root/.nix-defexpr/channels
