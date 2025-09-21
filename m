From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tebreak: mark as broken
Date: Sun, 21 Sep 2025 08:01:50 +0000
Message-ID: <444894.patch.53a3825e825e@nixpkgs.nixlore.dev>
In-Reply-To: <444894@nixpkgs.nixlore.dev>
References: <444894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444894/commits/53a3825e825e845f665190448d340e1ddbdc2abc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tebreak/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/te/tebreak/package.nix b/pkgs/by-name/te/tebreak/package.nix
index 1a8107b35310..54bf3af956e2 100644
--- a/pkgs/by-name/te/tebreak/package.nix
+++ b/pkgs/by-name/te/tebreak/package.nix
@@ -50,12 +50,17 @@ python3.pkgs.buildPythonApplication rec {
 
   pythonImportsCheck = [ "tebreak" ];
 
-  meta = with lib; {
+  meta = {
     description = "Find and characterise transposable element insertions";
     mainProgram = "tebreak";
     homepage = "https://github.com/adamewing/tebreak";
-    license = licenses.mit;
-    maintainers = with maintainers; [ jbedo ];
-    platforms = platforms.x86_64;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jbedo ];
+    platforms = lib.platforms.x86_64;
+    # Several tests are failing:
+    # - AttributeError: module 'skbio.alignment' has no attribute 'local_pairwise_align_ssw'.
+    #   Did you mean: 'local_pairwise_align'?
+    # - AssertionError: 6 != 0
+    broken = true;
   };
 }
