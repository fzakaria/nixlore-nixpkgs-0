From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tortoisehg: 6.9 -> 7.0.1
Date: Fri, 05 Sep 2025 14:29:52 +0000
Message-ID: <440437.patch.69318ec93e21@nixpkgs.nixlore.dev>
In-Reply-To: <440437@nixpkgs.nixlore.dev>
References: <440437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440437/commits/69318ec93e2100985bc41de5ada77f0bb5a3da88
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tortoisehg/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/to/tortoisehg/package.nix b/pkgs/by-name/to/tortoisehg/package.nix
index 5457a5cdfa7b..e44d4d6fdda8 100644
--- a/pkgs/by-name/to/tortoisehg/package.nix
+++ b/pkgs/by-name/to/tortoisehg/package.nix
@@ -6,16 +6,21 @@
   qt5,
 }:
 
-python3Packages.buildPythonApplication rec {
+let
+  version = "7.0.1";
+in
+python3Packages.buildPythonApplication {
   pname = "tortoisehg";
-  version = "6.9";
-  format = "setuptools";
+  inherit version;
+  pyproject = true;
 
   src = fetchurl {
     url = "https://www.mercurial-scm.org/release/tortoisehg/targz/tortoisehg-${version}.tar.gz";
-    hash = "sha256-j+HuAq/elnXIOoX4eoqMeOyGq3qjbdoJw6pcZsSa+AI=";
+    hash = "sha256-rCDLZ2ppD3Y71c31UNir/1pW1QBJViMP9JdoJiWf0nk=";
   };
 
+  build-system = with python3Packages; [ setuptools ];
+
   nativeBuildInputs = [
     qt5.wrapQtAppsHook
   ];
@@ -39,6 +44,7 @@ python3Packages.buildPythonApplication rec {
   # Convenient alias
   postInstall = ''
     ln -s $out/bin/thg $out/bin/tortoisehg
+    install -D --mode=0644 contrib/thg.desktop --target-directory $out/share/applications/
   '';
 
   # In python3Packages.buildPythonApplication doCheck is always true, and we
