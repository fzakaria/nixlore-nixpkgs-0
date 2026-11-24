From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: clarify correct location of versionCheckHook
Date: Tue, 24 Nov 2026 17:43:31 +0000
Message-ID: <592654.patch.dbccca531f34@nixpkgs.nixlore.dev>
In-Reply-To: <592654@nixpkgs.nixlore.dev>
References: <592654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592654/commits/dbccca531f34b2f592541d5ee692ad72a802dcf1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A number of versionCheckHooks are living in nativeCheckInputs instead
of nativeInstallCheckInputs, possibly because it's referenced in the
checkPhase section of the manual. Clarify this.
---
 doc/stdenv/stdenv.chapter.md | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 24ebe31d45f4..27c7e6112760 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -859,6 +859,11 @@ The check phase checks whether the package was built correctly by running its te
 
 It is highly recommended, for packages' sources that are not distributed with any tests, to at least use [`versionCheckHook`](#versioncheckhook) to test that the resulting executable is basically functional.
 
+::: {.note}
+A [`versionCheckHook`](#versioncheckhook) runs in the [`installCheckPhase`](#ssec-installCheck-phase), not the `checkPhase`.
+The hook should therefore be added to the `nativeInstallCheckInputs`, not the `nativeCheckInputs`, and the `installCheckPhase` should be explicitly enabled.
+:::
+
 #### Variables controlling the check phase {#variables-controlling-the-check-phase}
 
 ##### `doCheck` {#var-stdenv-doCheck}
