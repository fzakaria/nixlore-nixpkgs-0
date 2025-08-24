From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pygls: pin lsprotocol to 2023.0.1
Date: Sun, 24 Aug 2025 11:55:05 +0000
Message-ID: <436449.patch.09215d73515b@nixpkgs.nixlore.dev>
In-Reply-To: <436449@nixpkgs.nixlore.dev>
References: <436449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436449/commits/09215d73515bef579a9975076fa2733d5029e66e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygls/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pygls/default.nix b/pkgs/development/python-modules/pygls/default.nix
index 1fe85fb172f9..82c5c6c6c797 100644
--- a/pkgs/development/python-modules/pygls/default.nix
+++ b/pkgs/development/python-modules/pygls/default.nix
@@ -36,7 +36,16 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
-    lsprotocol
+    (lsprotocol.overridePythonAttrs (old: {
+      version = "2023.0.1";
+
+      src = fetchFromGitHub {
+        owner = "microsoft";
+        repo = "lsprotocol";
+        tag = "2023.0.1";
+        hash = "sha256-PHjLKazMaT6W4Lve1xNxm6hEwqE3Lr2m5L7Q03fqb68=";
+      };
+    }))
     typeguard
   ];
 
