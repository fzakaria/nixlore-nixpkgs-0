From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.httpie: correctly set mainProgram
Date: Wed, 08 Oct 2025 19:36:51 +0000
Message-ID: <450037.patch.9720d55ae7d4@nixpkgs.nixlore.dev>
In-Reply-To: <450037@nixpkgs.nixlore.dev>
References: <450037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450037/commits/9720d55ae7d4ad831d2ee82b899ed2ca044334cf
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httpie/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/httpie/default.nix b/pkgs/development/python-modules/httpie/default.nix
index 5e9aa84435df..3dc8b5dfa2a3 100644
--- a/pkgs/development/python-modules/httpie/default.nix
+++ b/pkgs/development/python-modules/httpie/default.nix
@@ -112,15 +112,16 @@ buildPythonPackage rec {
     "test_daemon_runner"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Command line HTTP client whose goal is to make CLI human-friendly";
     homepage = "https://httpie.org/";
     changelog = "https://github.com/httpie/httpie/blob/${version}/CHANGELOG.md";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
       antono
       relrod
       schneefux
     ];
+    mainProgram = "http";
   };
 }
