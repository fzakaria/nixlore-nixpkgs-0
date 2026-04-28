From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/concatLines: add test for empty list
Date: Tue, 28 Apr 2026 08:08:50 +0000
Message-ID: <514350.patch.5c9f6077a737@nixpkgs.nixlore.dev>
In-Reply-To: <514350@nixpkgs.nixlore.dev>
References: <514350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514350/commits/5c9f6077a737e503bbbb04ab24ae79c0dcde278d
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 916994152754..f257d9953fc3 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -559,6 +559,10 @@ runTests {
     ];
     expected = "a\nb\nc\n";
   };
+  testConcatLinesEmpty = {
+    expr = concatLines [ ];
+    expected = "";
+  };
 
   testMakeIncludePathWithPkgs = {
     expr = (
