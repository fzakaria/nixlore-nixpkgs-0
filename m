From: "ryan" <ryanmoodie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.logbook: use "dependencies" for Python runtime dependencies
Date: Tue, 14 Jul 2026 17:19:03 +0000
Message-ID: <541884.patch.fc51b99bfd6b@nixpkgs.nixlore.dev>
In-Reply-To: <541884@nixpkgs.nixlore.dev>
References: <541884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541884/commits/fc51b99bfd6b96fad9f924b01279752f5748ddea
X-GitHub-Login: eidoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/logbook/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/logbook/default.nix b/pkgs/development/python-modules/logbook/default.nix
index 6d1d05d08829..13608e257c30 100644
--- a/pkgs/development/python-modules/logbook/default.nix
+++ b/pkgs/development/python-modules/logbook/default.nix
@@ -35,10 +35,6 @@ buildPythonPackage (finalAttrs: {
     setuptools-rust
   ];
 
-  propagatedBuildInputs = [
-    typing-extensions
-  ];
-
   nativeBuildInputs = [
     cargo
     rustc
@@ -50,6 +46,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-xIjcK69rwtE86DfvD9qXEn8MDIvU0Dl+d4Fmw9BUuCM=";
   };
 
+  dependencies = [
+    typing-extensions
+  ];
+
   optional-dependencies = {
     execnet = [ execnet ];
     sqlalchemy = [ sqlalchemy ];
