From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] drbd: enable strictDeps
Date: Sun, 12 Apr 2026 19:54:40 +0000
Message-ID: <509355.patch.66e2ed3fa5e3@nixpkgs.nixlore.dev>
In-Reply-To: <509355@nixpkgs.nixlore.dev>
References: <509355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509355/commits/66e2ed3fa5e3dd25e94434a023cd7993ea314b6d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/drbd/utils.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/drbd/utils.nix b/pkgs/os-specific/linux/drbd/utils.nix
index 7d16146e4244..e547c659afb8 100644
--- a/pkgs/os-specific/linux/drbd/utils.nix
+++ b/pkgs/os-specific/linux/drbd/utils.nix
@@ -42,14 +42,16 @@ stdenv.mkDerivation rec {
     keyutils
     udevCheckHook
     gettext
+    perl
+    perlPackages.Po4a
   ];
 
   buildInputs = [
-    perl
-    perlPackages.Po4a
     gettext
   ];
 
+  strictDeps = true;
+
   configureFlags = [
     "--libdir=${placeholder "out"}/lib"
     "--sbindir=${placeholder "out"}/bin"
