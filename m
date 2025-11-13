From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cobang: 1.7.1 -> 1.9.0
Date: Thu, 13 Nov 2025 01:26:42 +0000
Message-ID: <461109.patch.d7e96043a0d1@nixpkgs.nixlore.dev>
In-Reply-To: <461109@nixpkgs.nixlore.dev>
References: <461109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461109/commits/d7e96043a0d1be5e473287277b52187eef63b6a5
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cobang/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/co/cobang/package.nix b/pkgs/by-name/co/cobang/package.nix
index 1b8bacc1ce9a..d33a566f4168 100644
--- a/pkgs/by-name/co/cobang/package.nix
+++ b/pkgs/by-name/co/cobang/package.nix
@@ -18,22 +18,16 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "cobang";
-  version = "1.7.1";
+  version = "1.9.1";
   pyproject = false; # Built with meson
 
   src = fetchFromGitHub {
     owner = "hongquan";
     repo = "CoBang";
     tag = "v${version}";
-    hash = "sha256-rBGz9g6+6jguJggBQKlyOWoME3VHOP8Gq4VtYywoVdI=";
+    hash = "sha256-jF6hWpOPbJKRyUWRyZdp4OziCdJupyFpNdrsiOdjByA=";
   };
 
-  # https://github.com/hongquan/CoBang/issues/117
-  postPatch = ''
-    substituteInPlace src/window.blp \
-      --replace-fail 'seeing-symbolic' 'scanner-symbolic'
-  '';
-
   nativeBuildInputs = [
     blueprint-compiler
     desktop-file-utils
