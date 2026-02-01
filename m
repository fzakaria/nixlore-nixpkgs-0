From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.skytemple-ssb-emulator: fix for python>=3.14
Date: Sun, 01 Feb 2026 09:44:11 +0000
Message-ID: <485880.patch.a1f09d2f52e5@nixpkgs.nixlore.dev>
In-Reply-To: <485880@nixpkgs.nixlore.dev>
References: <485880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485880/commits/a1f09d2f52e5b2ce1c572f825df839093bba92e4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking: https://github.com/NixOS/nixpkgs/issues/475732
---
 .../python-modules/skytemple-ssb-emulator/default.nix      | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/skytemple-ssb-emulator/default.nix b/pkgs/development/python-modules/skytemple-ssb-emulator/default.nix
index 2a12138274f5..cd27fc5abdc9 100644
--- a/pkgs/development/python-modules/skytemple-ssb-emulator/default.nix
+++ b/pkgs/development/python-modules/skytemple-ssb-emulator/default.nix
@@ -44,6 +44,13 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-MSPqQmC70pq+sEM8zJrrFiz32dorOJxr2G/y2H4EUQI=";
   };
 
+  env = {
+    # Python 3.14 compatibility
+    # error: the configured Python interpreter version (3.14) is newer than PyO3's maximum supported
+    # version (3.13)
+    PYO3_USE_ABI3_FORWARD_COMPATIBILITY = 1;
+  };
+
   build-system = [
     meson
     setuptools
