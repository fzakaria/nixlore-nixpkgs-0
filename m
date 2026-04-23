From: "f" <socials.fl@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vncdotool: Disable integration tests that require LibVNCServer examples
Date: Thu, 23 Apr 2026 19:05:52 +0000
Message-ID: <512872.patch.ffdb8f115eff@nixpkgs.nixlore.dev>
In-Reply-To: <512872@nixpkgs.nixlore.dev>
References: <512872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512872/commits/ffdb8f115eff87840cfc13641a04e0445256df69
X-GitHub-Login: crbyxwpzfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vncdotool/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/vncdotool/default.nix b/pkgs/development/python-modules/vncdotool/default.nix
index e09e95ab2698..83432c243a65 100644
--- a/pkgs/development/python-modules/vncdotool/default.nix
+++ b/pkgs/development/python-modules/vncdotool/default.nix
@@ -38,6 +38,16 @@ buildPythonPackage rec {
     pyvirtualdisplay
   ];
 
+  #  Disable integration tests that require LibVNCServer examples.
+  #  The pure Nix sandbox prohibits vncdotool to download these.
+  #
+  #  libvncserver outputs do not include examples since upstream
+  #  LibVNCServer does not easily provide examples.
+  #
+  #  Perhaps a Patch to tests/functional/libvncserver.py to provide
+  #  LibVNCServer examples via eg. LIBVNCSERVER_DIR is a solution.
+  disabledTestPaths = [ "tests/functional" ];
+
   pythonImportsCheck = [ "vncdotool" ];
 
   meta = {
