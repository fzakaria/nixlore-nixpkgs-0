From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] fetchurl: drop stale rewriteURL defaultText
Date: Fri, 22 May 2026 04:39:27 +0000
Message-ID: <522909.patch.56b4ce710ea9@nixpkgs.nixlore.dev>
In-Reply-To: <522909@nixpkgs.nixlore.dev>
References: <522909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522909/commits/56b4ce710ea96c6e52692373e92ffcfe44cd934c
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `rewriteURL` default was changed from `lib.id` to `null`, but the
`defaultText` override still rendered it as `(url: url)` in the manual.
`null` is a primitive the option-doc system renders natively, so just
drop the override.

Assisted-by: Claude Code (claude-opus-4-8)
---
 pkgs/top-level/config.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 701d44cd2605..f2066315efb5 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -433,7 +433,6 @@ let
         The intended use is to allow URL rewriting to insert company-internal mirrors, or work around company firewalls and similar network restrictions.
       '';
       default = null;
-      defaultText = literalExpression "(url: url)";
       example = literalExpression ''
         {
           # Use Nix like it's 2024! ;-)
