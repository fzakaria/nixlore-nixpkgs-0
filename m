From: "Dev380" <49997896+Dev380@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] profile-sync-daemon: 6.50 -> 7.04
Date: Fri, 09 Oct 2026 01:48:17 +0000
Message-ID: <571950.patch.58c34a539235@nixpkgs.nixlore.dev>
In-Reply-To: <571950@nixpkgs.nixlore.dev>
References: <571950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571950/commits/58c34a5392354288b693989b0ae3f5f55d40bc0d
X-GitHub-Login: Dev380
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md          |  2 ++
 .../pr/profile-sync-daemon/package.nix        | 24 ++++++++++++++-----
 2 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 33cdf427dd32..f7c4f78c5e31 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -119,6 +119,8 @@
 
 - `requireFile` now sets `meta.license = lib.licenses.unfree` by default. Users of `requireFile`-based derivations that preserve this default will need to explicitly allow their evaluation as described in [](#sec-allow-unfree).
 
+- `profile-sync-daemon` has been updated from `0.6.50` to `7.0.4`. This means that tmpfs mounting options other than overlayfs are not supported anymore (breaking change in `7.0.0`).
+
 - `texlive.combine` is deprecated and scheduled for removal in 27.05. Please migrate to `texliveSmall.withPackages` (see [](#sec-language-texlive-user-guide)).
 
 - `keycloak` was updated to >= 26.7.0 and includes some breaking internal (API) changes. See the [upstream migration guide](https://www.keycloak.org/docs/latest/upgrading/#migrating-to-26-7-0) for more information.
diff --git a/pkgs/by-name/pr/profile-sync-daemon/package.nix b/pkgs/by-name/pr/profile-sync-daemon/package.nix
index c5117b370235..b2b0f8b16d63 100644
--- a/pkgs/by-name/pr/profile-sync-daemon/package.nix
+++ b/pkgs/by-name/pr/profile-sync-daemon/package.nix
@@ -2,31 +2,43 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  util-linux,
   coreutils,
+  findutils,
+  fuse3,
+  fuse-overlayfs,
+  glib,
+  kmod,
+  rsync,
+  systemd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "profile-sync-daemon";
-  version = "6.50";
+  version = "7.04";
 
   src = fetchFromGitHub {
     owner = "graysky2";
     repo = "profile-sync-daemon";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Wb9YLxuu9i9s/Y6trz5NZDU9WRywe3138cp5Q2gWbxM=";
+    hash = "sha256-G2w5V9Eq19Jjx7PZcKH8bBZ3tOoghYaPQyMjlwFkARY=";
   };
 
   installPhase = ''
     PREFIX=\"\" DESTDIR=$out make install
+    patchShebangs $out/bin/profile-sync-daemon
+    patchShebangs $out/bin/psd-suspend-sync
+
     substituteInPlace $out/bin/profile-sync-daemon \
+      --replace "PATH=\$PATH:/sbin" \
+      "PATH=\$PATH:$out:${coreutils}/bin:${findutils}/bin:${fuse3}/bin:${fuse-overlayfs}/bin:${glib}/bin:${kmod}/bin:${rsync}/bin:${systemd}/bin" \
       --replace "/usr/" "$out/" \
       --replace "sudo " "/run/wrappers/bin/sudo "
     # $HOME detection fails (and is unnecessary)
     sed -i '/^HOME/d' $out/bin/profile-sync-daemon
-    substituteInPlace $out/bin/psd-overlay-helper \
-      --replace "PATH=/usr/bin:/bin" "PATH=${util-linux.bin}/bin:${coreutils}/bin" \
-      --replace "sudo " "/run/wrappers/bin/sudo "
+    substituteInPlace $out/bin/psd-suspend-sync \
+      --replace "/usr/bin" "$out/bin" \
+      --replace "gdbus monitor" "${glib}/bin/gdbus monitor" \
+      --replace "systemd-inhibit" "${systemd}/bin/systemd-inhibit"
   '';
 
   meta = {
