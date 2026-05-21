From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib.mirrorFunctionArgs: inline call to setFunctionArgs
Date: Thu, 21 May 2026 19:07:41 +0000
Message-ID: <522759.patch.19fcf5006ab7@nixpkgs.nixlore.dev>
In-Reply-To: <522759@nixpkgs.nixlore.dev>
References: <522759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522759/commits/19fcf5006ab7a2b131b91f0fe37411bfee467f23
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/trivial.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index fd48a0456b66..a13f45b7a22c 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -7,7 +7,6 @@ let
     functionArgs
     pathExists
     release
-    setFunctionArgs
     toBaseDigits
     version
     versionSuffix
@@ -1177,7 +1176,10 @@ in
     let
       fArgs = functionArgs f;
     in
-    g: setFunctionArgs g fArgs;
+    g: {
+      __functor = self: g;
+      __functionArgs = fArgs;
+    };
 
   /**
     Turns any non-callable values into constant functions.
