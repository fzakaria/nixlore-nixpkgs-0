From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.tiered-debug: fix tests with pluggy 1.7
Date: Tue, 10 Nov 2026 14:22:51 +0000
Message-ID: <586139.patch.15e6348698e4@nixpkgs.nixlore.dev>
In-Reply-To: <586139@nixpkgs.nixlore.dev>
References: <586139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586139/commits/15e6348698e4e141e6c918775b0a406449ef9b90
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tiered-debug/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/tiered-debug/default.nix b/pkgs/development/python-modules/tiered-debug/default.nix
index 75937691c058..88fe4233b27f 100644
--- a/pkgs/development/python-modules/tiered-debug/default.nix
+++ b/pkgs/development/python-modules/tiered-debug/default.nix
@@ -19,6 +19,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-PIqRReT+m5nlq9koD88XJMeUvUsRwrXCqZDTylZGgPg=";
   };
 
+  postPatch = ''
+    substituteInPlace tests/test_base.py \
+      --replace-fail 'expected = "pluggy._callers"' 'expected = "pluggy._execution"'
+  '';
+
   build-system = [ hatchling ];
 
   nativeCheckInputs = [
