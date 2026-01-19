From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] cvehound: use finalAttrs
Date: Mon, 19 Jan 2026 11:57:01 +0000
Message-ID: <481613.patch.f1bfb40ed258@nixpkgs.nixlore.dev>
In-Reply-To: <481613@nixpkgs.nixlore.dev>
References: <481613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481613/commits/f1bfb40ed25887e4a447918fa87929de1eeddbd2
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cv/cvehound/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cv/cvehound/package.nix b/pkgs/by-name/cv/cvehound/package.nix
index 1cf11fbd1de1..b785fbfe9569 100644
--- a/pkgs/by-name/cv/cvehound/package.nix
+++ b/pkgs/by-name/cv/cvehound/package.nix
@@ -6,7 +6,7 @@
   python3,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "cvehound";
   version = "1.2.1";
   pyproject = true;
@@ -14,7 +14,7 @@ python3.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "evdenis";
     repo = "cvehound";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-UvjmlAm/8B4KfE9grvvgn37Rui+ZRfs2oTLqYYgqcUQ=";
   };
 
@@ -48,7 +48,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = {
     description = "Tool to check linux kernel source dump for known CVEs";
     homepage = "https://github.com/evdenis/cvehound";
-    changelog = "https://github.com/evdenis/cvehound/blob/${src.rev}/ChangeLog";
+    changelog = "https://github.com/evdenis/cvehound/blob/${finalAttrs.src.rev}/ChangeLog";
     # See https://github.com/evdenis/cvehound/issues/22
     license = with lib.licenses; [
       gpl2Only
@@ -56,4 +56,4 @@ python3.pkgs.buildPythonApplication rec {
     ];
     maintainers = with lib.maintainers; [ ambroisie ];
   };
-}
+})
