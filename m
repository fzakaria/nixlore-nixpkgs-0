From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adriconf: 2.7.3 -> 2.7.5
Date: Sun, 01 Nov 2026 15:44:27 +0000
Message-ID: <581809.patch.1aac17ba2e5a@nixpkgs.nixlore.dev>
In-Reply-To: <581809@nixpkgs.nixlore.dev>
References: <581809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581809/commits/1aac17ba2e5a72fe5a3a5e2a84e63335ba2ab6fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adriconf/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ad/adriconf/package.nix b/pkgs/by-name/ad/adriconf/package.nix
index 550cd42d469d..c094d6f7ea9b 100644
--- a/pkgs/by-name/ad/adriconf/package.nix
+++ b/pkgs/by-name/ad/adriconf/package.nix
@@ -17,22 +17,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "adriconf";
-  version = "2.7.3";
+  version = "2.7.5";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "mesa";
     repo = "adriconf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MRZYAinBL4fzj/Nhhn22sJgupVMpoeeyOYYWTr+fK+E=";
+    hash = "sha256-6YKoN4EuQAZ+RQPuFuSAFYY+rlf1ogtIs3XkbvwlNKw=";
   };
 
-  # fix build with c23
-  #    error: 'uint16_t' does not name a type
-  postPatch = ''
-    sed -i '1i #include <cstdint>' adriconf/ValueObject/GPUInfo.h
-  '';
-
   nativeBuildInputs = [
     cmake
     gettext # msgfmt
