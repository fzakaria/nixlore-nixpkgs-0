From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] lib/strings/escapeNixString: partially apply primop
Date: Sat, 24 Oct 2026 03:23:27 +0000
Message-ID: <578148.patch.812a3eae987e@nixpkgs.nixlore.dev>
In-Reply-To: <578148@nixpkgs.nixlore.dev>
References: <578148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578148/commits/812a3eae987e44dd607dfd943b66909b0fd558f1
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 420cc2e11c72..c51a41af0662 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1440,7 +1440,11 @@ rec {
 
     :::
   */
-  escapeNixString = s: escape [ "$" ] (toJSON s);
+  escapeNixString =
+    let
+      escapeDollars = escape [ "$" ];
+    in
+    s: escapeDollars (toJSON s);
 
   /**
     Turn a string `s` into an exact regular expression
