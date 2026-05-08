From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] lib.modules: avoid isAttrs check for ?
Date: Fri, 08 May 2026 01:08:14 +0000
Message-ID: <517881.patch.d95430f87638@nixpkgs.nixlore.dev>
In-Reply-To: <517881@nixpkgs.nixlore.dev>
References: <517881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517881/commits/d95430f876385cfd464c367fb8c38cfbd49ecb3a
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

? is untyped in its input, and performs the isAttrs check already,
returning false.
---
 lib/modules.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 18d27dfe5ea3..f953b9e62a68 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1197,9 +1197,7 @@ let
           let
             d = head defs;
           in
-          addErrorContext "while evaluating definitions from `${d.file}':" (
-            !(isAttrs d.value && d.value ? _type)
-          )
+          addErrorContext "while evaluating definitions from `${d.file}':" (!d.value ? _type)
         )
       then
         {
