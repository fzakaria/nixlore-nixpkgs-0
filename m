From: "Soham S Gumaste" <sgumas2@uic.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/gvfs: Add missing binaries to installable.
Date: Mon, 01 Dec 2025 00:43:55 +0000
Message-ID: <466691.patch.3529bf1b41c1@nixpkgs.nixlore.dev>
In-Reply-To: <466691@nixpkgs.nixlore.dev>
References: <466691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466691/commits/3529bf1b41c1802f01fe884e8d0437d7e6867451
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gv/gvfs/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gv/gvfs/package.nix b/pkgs/by-name/gv/gvfs/package.nix
index 2e8ee141c156..22fa51478e4f 100644
--- a/pkgs/by-name/gv/gvfs/package.nix
+++ b/pkgs/by-name/gv/gvfs/package.nix
@@ -117,6 +117,7 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags = [
     "-Dsystemduserunitdir=${placeholder "out"}/lib/systemd/user"
     "-Dtmpfilesdir=no"
+    "--libexecdir=${placeholder "out"}/bin"
   ]
   ++ lib.optionals (!udevSupport) [
     "-Dgudev=false"
@@ -159,6 +160,11 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  # Retain backwards-compat with those relying on libexec
+  postInstall = ''
+    ln -s $out/bin $out/libexec
+  '';
+
   meta = with lib; {
     description =
       "Virtual Filesystem support library" + optionalString gnomeSupport " (full GNOME support)";
