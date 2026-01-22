From: =?utf-8?q?Dyego_Aur=C3=A9lio?= <dyegoaurelio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ci/nixf-diagnose: ignore prelude rules
Date: Thu, 22 Jan 2026 22:47:55 +0000
Message-ID: <482830.patch.820e836ea281@nixpkgs.nixlore.dev>
In-Reply-To: <482830@nixpkgs.nixlore.dev>
References: <482830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482830/commits/820e836ea28167ed6494aa6c6d88308aeaee4221
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- avoid treewide cleanup due to these new rules
- invalid nix code was getting auto fixed
---
 ci/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/ci/default.nix b/ci/default.nix
index 916b991b4ad0..540a0faea0ab 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -99,6 +99,13 @@ let
             "sema-unused-def-let"
             # Keep this rule, because we have `lib.or`.
             "or-identifier"
+            # TODO: remove after outstanding prelude diagnostics issues are fixed:
+            # https://github.com/nix-community/nixd/issues/761
+            # https://github.com/nix-community/nixd/issues/762
+            "sema-primop-removed-prefix"
+            "sema-primop-overridden"
+            "sema-constant-overridden"
+            "sema-primop-unknown"
           ];
         };
         settings.formatter.nixf-diagnose = {
