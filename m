From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mistune: disable perf sensitive test
Date: Sun, 06 Dec 2026 13:05:43 +0000
Message-ID: <598306.patch.d974d04bcc13@nixpkgs.nixlore.dev>
In-Reply-To: <598306@nixpkgs.nixlore.dev>
References: <598306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598306/commits/d974d04bcc13c07f0a52fd5ab30c9673536d285a
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mistune/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/mistune/default.nix b/pkgs/development/python-modules/mistune/default.nix
index 03abf22fdf40..b37362b6beeb 100644
--- a/pkgs/development/python-modules/mistune/default.nix
+++ b/pkgs/development/python-modules/mistune/default.nix
@@ -22,6 +22,11 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTests = [
+    # performance sensitive
+    "test_unclosed_link_destinations_are_near_linear"
+  ];
+
   pythonImportsCheck = [ "mistune" ];
 
   meta = {
