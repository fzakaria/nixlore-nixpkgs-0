From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] fetchzip: move extraPostFetch warning down where it is referenced
Date: Sun, 26 Oct 2025 20:09:50 +0000
Message-ID: <455994.patch.0a7fa9fe0a90@nixpkgs.nixlore.dev>
In-Reply-To: <455994@nixpkgs.nixlore.dev>
References: <455994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455994/commits/0a7fa9fe0a90d6709855ae61548a285f69779565
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchzip/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index 7e1452ae54a2..246ab3ea155b 100644
--- a/pkgs/build-support/fetchzip/default.nix
+++ b/pkgs/build-support/fetchzip/default.nix
@@ -33,10 +33,6 @@
   ...
 }@args:
 
-assert
-  (extraPostFetch != "")
-  -> lib.warn "use 'postFetch' instead of 'extraPostFetch' with 'fetchzip' and 'fetchFromGitHub' or 'fetchFromGitLab'." true;
-
 let
   tmpFilename =
     if extension != null then
@@ -93,7 +89,10 @@ fetchurl (
     )
     + ''
       ${postFetch}
-      ${extraPostFetch}
+      ${lib.warnIf (extraPostFetch != "")
+        "use 'postFetch' instead of 'extraPostFetch' with 'fetchzip' and 'fetchFromGitHub' or 'fetchFromGitLab'."
+        extraPostFetch
+      }
       chmod 755 "$out"
     '';
     # ^ Remove non-owner write permissions
