From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] lib/strings/isValidPosixName: partially apply primop
Date: Sat, 24 Oct 2026 03:23:26 +0000
Message-ID: <578148.patch.bfa9a21a0587@nixpkgs.nixlore.dev>
In-Reply-To: <578148@nixpkgs.nixlore.dev>
References: <578148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578148/commits/bfa9a21a0587a1cca45ca0a542365afac9a4ea5f
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 18dd49604098..420cc2e11c72 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1321,7 +1321,11 @@ rec {
 
     :::
   */
-  isValidPosixName = name: match "[a-zA-Z_][a-zA-Z0-9_]*" name != null;
+  isValidPosixName =
+    let
+      matchPosixName = match "[a-zA-Z_][a-zA-Z0-9_]*";
+    in
+    name: matchPosixName name != null;
 
   /**
     Translate a Nix value into a shell variable declaration, with proper escaping.
