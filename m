From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib.extendDerivation: don't inherit type unnecessarily
Date: Fri, 15 May 2026 23:22:55 +0000
Message-ID: <520652.patch.4ed4049814c3@nixpkgs.nixlore.dev>
In-Reply-To: <520652@nixpkgs.nixlore.dev>
References: <520652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520652/commits/4ed4049814c352e0f36b3e685e32d0373920931a
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Type is already set in builtins.derivation.
---
 lib/customisation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index d60cf3402cda..78b79f5df997 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -406,7 +406,7 @@ rec {
         outputName:
         commonAttrs
         // {
-          inherit (drv.${outputName}) type outputName;
+          inherit (drv.${outputName}) outputName;
           outputSpecified = true;
           drvPath =
             assert condition;
