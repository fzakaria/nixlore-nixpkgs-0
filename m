From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lib.extendDerivation: inherit outputName directly
Date: Fri, 15 May 2026 23:22:56 +0000
Message-ID: <520652.patch.4906fe469ee1@nixpkgs.nixlore.dev>
In-Reply-To: <520652@nixpkgs.nixlore.dev>
References: <520652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520652/commits/4906fe469ee1b4cd51ef1e71ca6770aca5b9b36e
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will just be defined as outputName in the original, so we can avoid
the lookup.
---
 lib/customisation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 78b79f5df997..e5e0581c4a60 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -406,7 +406,7 @@ rec {
         outputName:
         commonAttrs
         // {
-          inherit (drv.${outputName}) outputName;
+          inherit outputName;
           outputSpecified = true;
           drvPath =
             assert condition;
