From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.proto-plus: 1.27.0 -> 1.27.1, relax protobuf dependency
Date: Sun, 08 Mar 2026 18:16:16 +0000
Message-ID: <497977.patch.15839a2a76ce@nixpkgs.nixlore.dev>
In-Reply-To: <497977@nixpkgs.nixlore.dev>
References: <497977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497977/commits/15839a2a76ce778c619cafdde3125e9483e13c5e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.27.1 adds protobuf 7 support, but does not advertise it. Don't ask.
---
 pkgs/development/python-modules/proto-plus/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/proto-plus/default.nix b/pkgs/development/python-modules/proto-plus/default.nix
index 1db90239a52a..ea207883886b 100644
--- a/pkgs/development/python-modules/proto-plus/default.nix
+++ b/pkgs/development/python-modules/proto-plus/default.nix
@@ -11,20 +11,22 @@
 
 buildPythonPackage rec {
   pname = "proto-plus";
-  version = "1.27.0";
+  version = "1.27.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "proto-plus-python";
     tag = "v${version}";
-    hash = "sha256-Ya7BY0ZyAAEzomJVExd1cF5r11gTHXeHcjPRqkBjeuQ=";
+    hash = "sha256-B+CkOLzbpu3XXnH7MND5GCljG/bUyPPU57zXIIXoRiU=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [ protobuf ];
 
+  pythonRelaxDeps = [ "protobuf" ];
+
   nativeCheckInputs = [
     pytestCheckHook
     pytz
