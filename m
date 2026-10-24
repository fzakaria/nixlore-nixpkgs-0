From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] lib/strings/levenshtein: partially apply primops
Date: Sat, 24 Oct 2026 03:23:35 +0000
Message-ID: <578148.patch.9c82ea1282bf@nixpkgs.nixlore.dev>
In-Reply-To: <578148@nixpkgs.nixlore.dev>
References: <578148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578148/commits/9c82ea1282bfb082fe363f9c4406048d5fd8a418
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 88190f89645d..e0a8bcc008cf 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -3025,8 +3025,8 @@ rec {
     a: b:
     let
       # Two dimensional array with dimensions (stringLength a + 1, stringLength b + 1)
-      arr = genList (i: genList (j: dist i j) (stringLength b + 1)) (stringLength a + 1);
-      d = x: y: elemAt (elemAt arr x) y;
+      arr = genList (i: genList (dist i) (stringLength b + 1)) (stringLength a + 1);
+      d = x: elemAt (elemAt arr x);
       dist =
         i: j:
         let
