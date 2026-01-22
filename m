From: =?utf-8?q?Dyego_Aur=C3=A9lio?= <dyegoaurelio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ci/nixf-diagnose: ignore prelude rules
Date: Thu, 22 Jan 2026 22:50:44 +0000
Message-ID: <482833.patch.2b203eded376@nixpkgs.nixlore.dev>
In-Reply-To: <482833@nixpkgs.nixlore.dev>
References: <482833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482833/commits/2b203eded376398a57ac8f3ba110124b65443b33
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- avoid treewide cleanup due to these new rules
- invalid nix code was getting auto fixed

(cherry picked from commit cd60f55468aef60194f23b36c90a644d5c756c8f)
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
