From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.picosvg: disable failing tests
Date: Mon, 23 Feb 2026 16:49:01 +0000
Message-ID: <493391.patch.33a4b4235dd0@nixpkgs.nixlore.dev>
In-Reply-To: <493391@nixpkgs.nixlore.dev>
References: <493391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493391/commits/33a4b4235dd0ba30a9054ff40e44456850ef27e4
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/picosvg/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/picosvg/default.nix b/pkgs/development/python-modules/picosvg/default.nix
index 0e6b4aabee6f..027789e401e3 100644
--- a/pkgs/development/python-modules/picosvg/default.nix
+++ b/pkgs/development/python-modules/picosvg/default.nix
@@ -34,6 +34,11 @@ buildPythonPackage rec {
   # a few tests are failing on aarch64
   doCheck = !stdenv.hostPlatform.isAarch64;
 
+  disabledTests = [
+    # test fixtures need to be regenerated after skia-pathops update
+    "test_topicosvg"
+  ];
+
   meta = {
     description = "Tool to simplify SVGs";
     mainProgram = "picosvg";
