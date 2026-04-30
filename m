From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] lib.makeOverridable: avoid optionalAttrs merge
Date: Thu, 30 Apr 2026 17:40:12 +0000
Message-ID: <515116.patch.c33811716d42@nixpkgs.nixlore.dev>
In-Reply-To: <515116@nixpkgs.nixlore.dev>
References: <515116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515116/commits/c33811716d42e163f76f6d2b5cbe0c1c5777e40a
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index fdaf80c9b6b8..f20298cb8808 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -168,8 +168,8 @@ rec {
             f
             // fDecorated
             # Decorate f.override if presented
-            // lib.optionalAttrs (f ? override) {
-              override = fdrv: makeOverridable (f.override fdrv);
+            // {
+              ${if f ? override then "override" else null} = fdrv: makeOverridable (f.override fdrv);
             }
           )
             (mirrorArgs f')
