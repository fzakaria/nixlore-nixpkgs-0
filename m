From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tests.overriding: add overridePythonAttrs-plain
Date: Mon, 12 Jan 2026 06:55:37 +0000
Message-ID: <479258.patch.d4956bb361b6@nixpkgs.nixlore.dev>
In-Reply-To: <479258@nixpkgs.nixlore.dev>
References: <479258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479258/commits/d4956bb361b6f3eb689e313b9fa0c27d7dddd93e
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/overriding.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
index e207e8280545..b536097cad85 100644
--- a/pkgs/test/overriding.nix
+++ b/pkgs/test/overriding.nix
@@ -465,6 +465,10 @@ let
         expr = (applyOverridePythonAttrs (applyOverridePythonAttrs package-stub)).overridePythonAttrsFlag;
         expected = 2;
       };
+      overridePythonAttrs-plain = {
+        expr = (package-stub.overridePythonAttrs { overridePythonAttrsFlag = 0; }).overridePythonAttrsFlag;
+        expected = 0;
+      };
       overrideAttrs-overridePythonAttrs-test-overrideAttrs = {
         expr = {
           inherit (applyOverridePythonAttrs (overrideAttrsFooBar package-stub))
