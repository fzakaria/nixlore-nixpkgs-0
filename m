From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gdbgui: migrate to pyproject
Date: Mon, 01 Jun 2026 16:59:26 +0000
Message-ID: <526789.patch.6d28be340fa1@nixpkgs.nixlore.dev>
In-Reply-To: <526789@nixpkgs.nixlore.dev>
References: <526789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526789/commits/6d28be340fa1767fc8ca7f394b8d36c44c5c11a0
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/gdbgui/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/gdbgui/default.nix b/pkgs/development/tools/misc/gdbgui/default.nix
index 7451dbca5aa9..af8aeda8b00a 100644
--- a/pkgs/development/tools/misc/gdbgui/default.nix
+++ b/pkgs/development/tools/misc/gdbgui/default.nix
@@ -9,11 +9,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gdbgui";
 
   version = "0.15.3.0";
-  format = "setuptools";
+  pyproject = true;
+
+  build-system = with python3Packages; [ setuptools ];
 
   buildInputs = [ gdb ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     eventlet
     flask-compress
     flask-socketio
