From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] meta.problems: Make maintainerless problem disallowed internally
Date: Fri, 12 Jun 2026 23:05:41 +0000
Message-ID: <531180.patch.0f3b2caba1b2@nixpkgs.nixlore.dev>
In-Reply-To: <531180@nixpkgs.nixlore.dev>
References: <531180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531180/commits/0f3b2caba1b28ebf8a7563173f84ba8ea0bcfbe5
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enforces that any packages that are evaluated can't depend on other
evaluated attributes that have problems
---
 pkgs/stdenv/generic/problems.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix
index dc8c93b2ca6c..1d93dbe234b9 100644
--- a/pkgs/stdenv/generic/problems.nix
+++ b/pkgs/stdenv/generic/problems.nix
@@ -76,7 +76,7 @@ rec {
     maintainerless = {
       manualAllowed = false;
       isUnique = false;
-      nixpkgsInternalUseAllowed = true;
+      nixpkgsInternalUseAllowed = false;
       automatic = {
         condition =
           # To get usable output, we want to avoid flagging "internal" derivations.
