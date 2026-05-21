From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.pycharm-oss: 2025.3.3 -> 2025.3
Date: Thu, 21 May 2026 21:24:58 +0000
Message-ID: <522797.patch.2b9550d3f5b0@nixpkgs.nixlore.dev>
In-Reply-To: <522797@nixpkgs.nixlore.dev>
References: <522797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522797/commits/2b9550d3f5b09a40b83502325258c59cd46be160
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/ides/pycharm-oss.nix    |    9 +-
 .../source/pycharm_maven_artefacts.json       | 1437 +++++++----------
 2 files changed, 616 insertions(+), 830 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
index d8ef51c64488..6ee939112650 100644
--- a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
+++ b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
@@ -7,11 +7,11 @@
 let
   src = mkJetBrainsSource {
     # update-script-start: source-args
-    version = "2025.3.3";
-    buildNumber = "253.31033.139";
+    version = "2025.3";
+    buildNumber = "253.28294.336";
     buildType = "pycharm";
-    ideaHash = "sha256-GRlWzpHvgy7P+vw+UWApyPpLLzWiHmvsC8HLPUyrshQ=";
-    androidHash = "sha256-FA/6ry1M7+RISJL+2SR9QkDvAGJAkXhFMh9YoOEU5nk=";
+    ideaHash = "sha256-ui6oICJbtfyIMT4y8rZvX14/RwTZGIqZTKAHtvk3uBA=";
+    androidHash = "sha256-gvZTszYWUFQm88fciRND/LAdD6t/SNSSEDxmJNTcRSU=";
     jpsHash = "sha256-iHpt926BDLNUwHRXvkqVgwlWiLo1qSZEaGeJcS0Fjmk=";
     restarterHash = "sha256-acCmC58URd6p9uKZrm0qWgdZkqu9yqCs23v8qgxV2Ag=";
     mvnDeps = ../source/pycharm_maven_artefacts.json;
@@ -20,6 +20,7 @@ let
       "packages.jetbrains.team/maven/p/ij/intellij-dependencies"
       "dl.google.com/dl/android/maven2"
       "download.jetbrains.com/teamcity-repository"
+      "maven.pkg.jetbrains.space/kotlin/p/kotlin/kotlin-ide-plugin-dependencies"
       "packages.jetbrains.team/maven/p/grazi/grazie-platform-public"
       "packages.jetbrains.team/maven/p/kpm/public"
       "packages.jetbrains.team/maven/p/ki/maven"
diff --git a/pkgs/applications/editors/jetbrains/source/pycharm_maven_artefacts.json b/pkgs/applications/editors/jetbrains/source/pycharm_maven_artefacts.json
index 750a8dee2e0d..daf12461144f 100644
--- a/pkgs/applications/editors/jetbrains/source/pycharm_maven_artefacts.json
+++ b/pkgs/applications/editors/jetbrains/source/pycharm_maven_artefacts.json
@@ -89,16 +89,6 @@
         "hash": "d9c0813e00ff06888f30008098a3938a348863ee65c0b7f9a6aa524bb10982bf",
         "path": "ai/grazie/model/model-common-jvm/0.8.74/model-common-jvm-0.8.74.jar"
     },
-    {
-        "url": "ai/grazie/model/model-common-jvm/0.8.74/model-common-jvm-0.8.74.jar",
-        "hash": "d9c0813e00ff06888f30008098a3938a348863ee65c0b7f9a6aa524bb10982bf",
-        "path": "ai/grazie/model/model-common-jvm/0.8.74/model-common-jvm-0.8.74.jar"
-    },
-    {
-        "url": "ai/grazie/model/model-def-jvm/0.8.74/model-def-jvm-0.8.74.jar",
-        "hash": "d79871ceab86ee827ee1f1f069ffccb5da3fba05b7cd9829b4deca5936126fef",
-        "path": "ai/grazie/model/model-def-jvm/0.8.74/model-def-jvm-0.8.74.jar"
-    },
     {
         "url": "ai/grazie/model/model-def-jvm/0.8.74/model-def-jvm-0.8.74.jar",
         "hash": "d79871ceab86ee827ee1f1f069ffccb5da3fba05b7cd9829b4deca5936126fef",
@@ -129,11 +119,6 @@
         "hash": "99cac5b6a3d8cd6e32333bb88c1aead22c7360a1471ea4a546425b822546f57f",
         "path": "ai/grazie/model/model-gec-jvm/0.8.74/model-gec-jvm-0.8.74.jar"
     },
-    {
-        "url": "ai/grazie/model/model-gec-jvm/0.8.74/model-gec-jvm-0.8.74.jar",
-        "hash": "99cac5b6a3d8cd6e32333bb88c1aead22c7360a1471ea4a546425b822546f57f",
-        "path": "ai/grazie/model/model-gec-jvm/0.8.74/model-gec-jvm-0.8.74.jar"
-    },
     {
         "url": "ai/grazie/model/model-indexing-jvm/0.8.74/model-indexing-jvm-0.8.74.jar",
         "hash": "664721a747bad766340aed882e265f01be3575a4d4800b003df35cbd9c698f6c",
@@ -159,11 +144,6 @@
         "hash": "f2c12ec41507a192df5740a91ef004b6587e7a3d542741d010ff099ff523246f",
         "path": "ai/grazie/model/model-ner-jvm/0.8.74/model-ner-jvm-0.8.74.jar"
     },
-    {
-        "url": "ai/grazie/model/model-ner-jvm/0.8.74/model-ner-jvm-0.8.74.jar",
-        "hash": "f2c12ec41507a192df5740a91ef004b6587e7a3d542741d010ff099ff523246f",
-        "path": "ai/grazie/model/model-ner-jvm/0.8.74/model-ner-jvm-0.8.74.jar"
-    },
     {
         "url": "ai/grazie/model/model-nlc-jvm/0.8.74/model-nlc-jvm-0.8.74.jar",
         "hash": "84f506f92fa7f48e222215ce53ad898aa2f37f5df154a0679c3750976bac001b",
@@ -214,11 +194,6 @@
         "hash": "fa7db0b8e4cad3a8951c91d6d09c2c6baf8ae9008b0b59d76158cf2282797caa",
         "path": "ai/grazie/model/model-text-jvm/0.8.74/model-text-jvm-0.8.74.jar"
     },
-    {
-        "url": "ai/grazie/model/model-text-jvm/0.8.74/model-text-jvm-0.8.74.jar",
-        "hash": "fa7db0b8e4cad3a8951c91d6d09c2c6baf8ae9008b0b59d76158cf2282797caa",
-        "path": "ai/grazie/model/model-text-jvm/0.8.74/model-text-jvm-0.8.74.jar"
-    },
     {
         "url": "ai/grazie/model/model-tone-formality-jvm/0.8.74/model-tone-formality-jvm-0.8.74.jar",
         "hash": "5596f5406cc20b0f0eb1a95733a39924eff44d443bc9b9d49687268d636f59d0",
@@ -229,16 +204,6 @@
         "hash": "ed6ca179c61ad44fd3a0b0401f6f25bfef680e3a3e704e83249ce5c26dc1a505",
         "path": "ai/grazie/model/model-tree-jvm/0.8.74/model-tree-jvm-0.8.74.jar"
     },
-    {
-        "url": "ai/grazie/model/model-tree-jvm/0.8.74/model-tree-jvm-0.8.74.jar",
-        "hash": "ed6ca179c61ad44fd3a0b0401f6f25bfef680e3a3e704e83249ce5c26dc1a505",
-        "path": "ai/grazie/model/model-tree-jvm/0.8.74/model-tree-jvm-0.8.74.jar"
-    },
-    {
-        "url": "ai/grazie/model/swagger-annotations-jvm/0.8.74/swagger-annotations-jvm-0.8.74.jar",
-        "hash": "e3c8ebc2e1d06fd9efece9fed214d80e16416b6630567d891e200dcad2f07144",
-        "path": "ai/grazie/model/swagger-annotations-jvm/0.8.74/swagger-annotations-jvm-0.8.74.jar"
-    },
     {
         "url": "ai/grazie/model/swagger-annotations-jvm/0.8.74/swagger-annotations-jvm-0.8.74.jar",
         "hash": "e3c8ebc2e1d06fd9efece9fed214d80e16416b6630567d891e200dcad2f07144",
@@ -264,26 +229,11 @@
         "hash": "fae2d16393c9b42f5808021204f0989a27c825a72128eef943e9ebe1702d5ea1",
         "path": "ai/grazie/nlp/nlp-common-jvm/0.8.74/nlp-common-jvm-0.8.74.jar"
     },
-    {
-        "url": "ai/grazie/nlp/nlp-common-jvm/0.8.74/nlp-common-jvm-0.8.74.jar",
-        "hash": "fae2d16393c9b42f5808021204f0989a27c825a72128eef943e9ebe1702d5ea1",
-        "path": "ai/grazie/nlp/nlp-common-jvm/0.8.74/nlp-common-jvm-0.8.74.jar"
-    },
     {
         "url": "ai/grazie/nlp/nlp-detect-jvm/0.8.74/nlp-detect-jvm-0.8.74.jar",
         "hash": "887f672cc8b16ad9ca2a660bcd46d32cfa5fa6a726eca23c61ff5eceaab4af35",
         "path": "ai/grazie/nlp/nlp-detect-jvm/0.8.74/nlp-detect-jvm-0.8.74.jar"
     },
-    {
-        "url": "ai/grazie/nlp/nlp-detect-jvm/0.8.74/nlp-detect-jvm-0.8.74.jar",
-        "hash": "887f672cc8b16ad9ca2a660bcd46d32cfa5fa6a726eca23c61ff5eceaab4af35",
-        "path": "ai/grazie/nlp/nlp-detect-jvm/0.8.74/nlp-detect-jvm-0.8.74.jar"
-    },
-    {
-        "url": "ai/grazie/nlp/nlp-langs-jvm/0.8.74/nlp-langs-jvm-0.8.74.jar",
-        "hash": "8619419456eb300942b819ce1046d7f6aa170efe892321a2d9e25ef7df612331",
-        "path": "ai/grazie/nlp/nlp-langs-jvm/0.8.74/nlp-langs-jvm-0.8.74.jar"
-    },
     {
         "url": "ai/grazie/nlp/nlp-langs-jvm/0.8.74/nlp-langs-jvm-0.8.74.jar",
         "hash": "8619419456eb300942b819ce1046d7f6aa170efe892321a2d9e25ef7df612331",
@@ -294,16 +244,6 @@
         "hash": "97b03ed0b5c87cb486c64b1ed6574e05be2f3331d4ac394c85f35c24cb7a0f44",
         "path": "ai/grazie/nlp/nlp-patterns-jvm/0.8.74/nlp-patterns-jvm-0.8.74.jar"
     },
-    {
-        "url": "ai/grazie/nlp/nlp-patterns-jvm/0.8.74/nlp-patterns-jvm-0.8.74.jar",
-        "hash": "97b03ed0b5c87cb486c64b1ed6574e05be2f3331d4ac394c85f35c24cb7a0f44",
-        "path": "ai/grazie/nlp/nlp-patterns-jvm/0.8.74/nlp-patterns-jvm-0.8.74.jar"
-    },
-    {
-        "url": "ai/grazie/nlp/nlp-phonetics-jvm/0.8.74/nlp-phonetics-jvm-0.8.74.jar",
-        "hash": "ea4cd2ec177029c88ab81e3b120d2c9aacc01997dc2ecc9ada5e22de9f10d723",
-        "path": "ai/grazie/nlp/nlp-phonetics-jvm/0.8.74/nlp-phonetics-jvm-0.8.74.jar"
-    },
     {
         "url": "ai/grazie/nlp/nlp-phonetics-jvm/0.8.74/nlp-phonetics-jvm-0.8.74.jar",
         "hash": "ea4cd2ec177029c88ab81e3b120d2c9aacc01997dc2ecc9ada5e22de9f10d723",
@@ -314,21 +254,6 @@
         "hash": "0fbf476e73762b15509264e31e282bfb1a63342a8e0c6921d88c24c4eaf3c2a3",
         "path": "ai/grazie/nlp/nlp-similarity-jvm/0.8.74/nlp-similarity-jvm-0.8.74.jar"
     },
-    {
-        "url": "ai/grazie/nlp/nlp-similarity-jvm/0.8.74/nlp-similarity-jvm-0.8.74.jar",
-        "hash": "0fbf476e73762b15509264e31e282bfb1a63342a8e0c6921d88c24c4eaf3c2a3",
-        "path": "ai/grazie/nlp/nlp-similarity-jvm/0.8.74/nlp-similarity-jvm-0.8.74.jar"
-    },
-    {
-        "url": "ai/grazie/nlp/nlp-similarity-jvm/0.8.74/nlp-similarity-jvm-0.8.74.jar",
-        "hash": "0fbf476e73762b15509264e31e282bfb1a63342a8e0c6921d88c24c4eaf3c2a3",
-        "path": "ai/grazie/nlp/nlp-similarity-jvm/0.8.74/nlp-similarity-jvm-0.8.74.jar"
-    },
-    {
-        "url": "ai/grazie/nlp/nlp-tokenizer-jvm/0.8.74/nlp-tokenizer-jvm-0.8.74.jar",
-        "hash": "b45bd05287973a6e30611933a5aa285d2115ea2f16545108f9285922dd71ca90",
-        "path": "ai/grazie/nlp/nlp-tokenizer-jvm/0.8.74/nlp-tokenizer-jvm-0.8.74.jar"
-    },
     {
         "url": "ai/grazie/nlp/nlp-tokenizer-jvm/0.8.74/nlp-tokenizer-jvm-0.8.74.jar",
         "hash": "b45bd05287973a6e30611933a5aa285d2115ea2f16545108f9285922dd71ca90",
@@ -345,29 +270,24 @@
         "path": "ai/grazie/spell/gec-spell-engine-local/0.8.74/gec-spell-engine-local-0.8.74.jar"
     },
     {
-        "url": "ai/grazie/spell/gec-spell-engine-local/0.8.74/gec-spell-engine-local-0.8.74.jar",
-        "hash": "9bc5a572406da07a704d5e71e662dd183dfe9385e7c06cab1a49debc5a355638",
-        "path": "ai/grazie/spell/gec-spell-engine-local/0.8.74/gec-spell-engine-local-0.8.74.jar"
+        "url": "ai/grazie/spell/hunspell-de/0.2.318/hunspell-de-0.2.318.jar",
+        "hash": "4532f6939496a445fcb414851775da773c0ec267578843eac780f4471de091a4",
+        "path": "ai/grazie/spell/hunspell-de/0.2.318/hunspell-de-0.2.318.jar"
     },
     {
-        "url": "ai/grazie/spell/hunspell-de/0.2.327/hunspell-de-0.2.327.jar",
-        "hash": "41ace2052e81a529fdaca24d9ac47a1323d7ac91a4e764481ef4b84477483b42",
-        "path": "ai/grazie/spell/hunspell-de/0.2.327/hunspell-de-0.2.327.jar"
+        "url": "ai/grazie/spell/hunspell-en/0.2.318/hunspell-en-0.2.318.jar",
+        "hash": "2156335fe8fdc263beae3912178385c7ef7ea6472fafd429177479d260b20f80",
+        "path": "ai/grazie/spell/hunspell-en/0.2.318/hunspell-en-0.2.318.jar"
     },
     {
-        "url": "ai/grazie/spell/hunspell-en/0.2.327/hunspell-en-0.2.327.jar",
-        "hash": "474f2837876c3d31ceccd1fad2e28336553ab21472910cd2654aaa3373a3d031",
-        "path": "ai/grazie/spell/hunspell-en/0.2.327/hunspell-en-0.2.327.jar"
+        "url": "ai/grazie/spell/hunspell-ru/0.2.318/hunspell-ru-0.2.318.jar",
+        "hash": "8774adc464d22899bb61621f9d8ed4900ba131163e3ff64b8b835f56736d8c14",
+        "path": "ai/grazie/spell/hunspell-ru/0.2.318/hunspell-ru-0.2.318.jar"
     },
     {
-        "url": "ai/grazie/spell/hunspell-ru/0.2.327/hunspell-ru-0.2.327.jar",
-        "hash": "8c2b71691fbbc75cd6868aa6e7948f637470ba8b559cf6c98cacfe6b024f3513",
-        "path": "ai/grazie/spell/hunspell-ru/0.2.327/hunspell-ru-0.2.327.jar"
-    },
-    {
-        "url": "ai/grazie/spell/hunspell-uk/0.2.327/hunspell-uk-0.2.327.jar",
-        "hash": "155565ea33fdac34ffc3117bf645493a245a655eb2030b40f5f532348e72a81a",
-        "path": "ai/grazie/spell/hunspell-uk/0.2.327/hunspell-uk-0.2.327.jar"
+        "url": "ai/grazie/spell/hunspell-uk/0.2.318/hunspell-uk-0.2.318.jar",
+        "hash": "a1366fa763f5da5c436c6a94623acdd53370ee59ecc16652dda0a544f468a2bc",
+        "path": "ai/grazie/spell/hunspell-uk/0.2.318/hunspell-uk-0.2.318.jar"
     },
     {
         "url": "ai/grazie/tasks-library/tasks-library-api-jvm/0.4.14/tasks-library-api-jvm-0.4.14.jar",
@@ -424,11 +344,6 @@
         "hash": "e1cc87b2a052ce4e4124abc6cd6d9c14dbc9e3319f854eb5829d44af860cb7f6",
         "path": "ai/grazie/utils/utils-common-jvm/0.8.74/utils-common-jvm-0.8.74.jar"
     },
-    {
-        "url": "ai/grazie/utils/utils-common-jvm/0.8.74/utils-common-jvm-0.8.74.jar",
-        "hash": "e1cc87b2a052ce4e4124abc6cd6d9c14dbc9e3319f854eb5829d44af860cb7f6",
-        "path": "ai/grazie/utils/utils-common-jvm/0.8.74/utils-common-jvm-0.8.74.jar"
-    },
     {
         "url": "ai/grazie/utils/utils-jwt-jvm/0.8.74/utils-jwt-jvm-0.8.74.jar",
         "hash": "23c6617feff191e38ebc1be8b17c23e703373c5d68dc894875a228816d5fa6cf",
@@ -455,9 +370,14 @@
         "path": "ai/grazie/utils/utils-multiplatform-jvm/0.8.74/utils-multiplatform-jvm-0.8.74.jar"
     },
     {
-        "url": "ai/grazie/utils/utils-multiplatform-jvm/0.8.74/utils-multiplatform-jvm-0.8.74.jar",
-        "hash": "ce5f571e5eae530cc4835d99977181a545bc07c85755b5b73a1bfb1a669f40d1",
-        "path": "ai/grazie/utils/utils-multiplatform-jvm/0.8.74/utils-multiplatform-jvm-0.8.74.jar"
+        "url": "androidx/annotation/annotation-jvm/1.8.0/annotation-jvm-1.8.0.jar",
+        "hash": "9aab326d9492800991854360ac248f493ce7f7c3183519309b78ace9e240f6f6",
+        "path": "androidx/annotation/annotation-jvm/1.8.0/annotation-jvm-1.8.0.jar"
+    },
+    {
+        "url": "androidx/annotation/annotation-jvm/1.8.0/annotation-jvm-1.8.0.jar",
+        "hash": "9aab326d9492800991854360ac248f493ce7f7c3183519309b78ace9e240f6f6",
+        "path": "androidx/annotation/annotation-jvm/1.8.0/annotation-jvm-1.8.0.jar"
     },
     {
         "url": "androidx/annotation/annotation-jvm/1.9.1/annotation-jvm-1.9.1.jar",
@@ -469,75 +389,125 @@
         "hash": "d38d63edb30f1467818d50aaf05f8a692dea8b31392a049bfa991b159ad5b692",
         "path": "androidx/annotation/annotation/1.1.0/annotation-1.1.0.jar"
     },
+    {
+        "url": "androidx/annotation/annotation/1.8.0/annotation-1.8.0.jar",
+        "hash": "fe70ace6f942a5fc29045bb2fe25b4e77bdc742dc69f76ed65b39c3ae185888e",
+        "path": "androidx/annotation/annotation/1.8.0/annotation-1.8.0.jar"
+    },
+    {
+        "url": "androidx/annotation/annotation/1.8.0/annotation-1.8.0.jar",
+        "hash": "fe70ace6f942a5fc29045bb2fe25b4e77bdc742dc69f76ed65b39c3ae185888e",
+        "path": "androidx/annotation/annotation/1.8.0/annotation-1.8.0.jar"
+    },
+    {
+        "url": "androidx/arch/core/core-common/2.2.0/core-common-2.2.0.jar",
+        "hash": "65308a06b1c00ee186cb9e19321383f043b993813f1522c47f4a3e3303bdba41",
+        "path": "androidx/arch/core/core-common/2.2.0/core-common-2.2.0.jar"
+    },
+    {
+        "url": "androidx/arch/core/core-common/2.2.0/core-common-2.2.0.jar",
+        "hash": "65308a06b1c00ee186cb9e19321383f043b993813f1522c47f4a3e3303bdba41",
+        "path": "androidx/arch/core/core-common/2.2.0/core-common-2.2.0.jar"
+    },
     {
         "url": "androidx/arch/core/core-common/2.2.0/core-common-2.2.0.jar",
         "hash": "65308a06b1c00ee186cb9e19321383f043b993813f1522c47f4a3e3303bdba41",
         "path": "androidx/arch/core/core-common/2.2.0/core-common-2.2.0.jar"
     },
+    {
+        "url": "androidx/collection/collection-jvm/1.4.0/collection-jvm-1.4.0.jar",
+        "hash": "d5cf7b72647c7995071588fe870450ff9c8f127f253d2d4851e161b800f67ae0",
+        "path": "androidx/collection/collection-jvm/1.4.0/collection-jvm-1.4.0.jar"
+    },
+    {
+        "url": "androidx/collection/collection-jvm/1.4.0/collection-jvm-1.4.0.jar",
+        "hash": "d5cf7b72647c7995071588fe870450ff9c8f127f253d2d4851e161b800f67ae0",
+        "path": "androidx/collection/collection-jvm/1.4.0/collection-jvm-1.4.0.jar"
+    },
     {
         "url": "androidx/collection/collection-jvm/1.5.0/collection-jvm-1.5.0.jar",
         "hash": "70b35924e4babcdffa37d0e575ee039c56a2d97123342624c48b603233704341",
         "path": "androidx/collection/collection-jvm/1.5.0/collection-jvm-1.5.0.jar"
     },
     {
-        "url": "androidx/compose/runtime/runtime-annotation-jvm/1.10.0/runtime-annotation-jvm-1.10.0.jar",
+        "url": "androidx/compose/runtime/runtime-annotation-jvm/1.10.0-alpha02/runtime-annotation-jvm-1.10.0-alpha02.jar",
         "hash": "f89dda8bcd73876d0fc16568844b2bd79443ee7ca62810874d25c7dcaa394bd6",
-        "path": "androidx/compose/runtime/runtime-annotation-jvm/1.10.0/runtime-annotation-jvm-1.10.0.jar"
+        "path": "androidx/compose/runtime/runtime-annotation-jvm/1.10.0-alpha02/runtime-annotation-jvm-1.10.0-alpha02.jar"
+    },
+    {
+        "url": "androidx/compose/runtime/runtime-desktop/1.10.0-alpha02/runtime-desktop-1.10.0-alpha02.jar",
+        "hash": "63f2c95fcb64a90370d064d2fc32e7db36e044b6c39476c519a3579c877ae734",
+        "path": "androidx/compose/runtime/runtime-desktop/1.10.0-alpha02/runtime-desktop-1.10.0-alpha02.jar"
+    },
+    {
+        "url": "androidx/compose/runtime/runtime-saveable-desktop/1.10.0-alpha02/runtime-saveable-desktop-1.10.0-alpha02.jar",
+        "hash": "edfb532b388995b5147936b9342936d4f202c8bb70b1022b6251d365680c7909",
+        "path": "androidx/compose/runtime/runtime-saveable-desktop/1.10.0-alpha02/runtime-saveable-desktop-1.10.0-alpha02.jar"
     },
     {
-        "url": "androidx/compose/runtime/runtime-desktop/1.10.0/runtime-desktop-1.10.0.jar",
-        "hash": "b195860542f612de0512b54a75353e0f6d58815f0c9530a03bc5b0e734474829",
-        "path": "androidx/compose/runtime/runtime-desktop/1.10.0/runtime-desktop-1.10.0.jar"
+        "url": "androidx/lifecycle/lifecycle-common-jvm/2.10.0-alpha03/lifecycle-common-jvm-2.10.0-alpha03.jar",
+        "hash": "ee37d7927dba6cffd167c6244fc33e483f2b6d407def89395c8a2986bc2504c5",
+        "path": "androidx/lifecycle/lifecycle-common-jvm/2.10.0-alpha03/lifecycle-common-jvm-2.10.0-alpha03.jar"
     },
     {
-        "url": "androidx/compose/runtime/runtime-retain-desktop/1.10.0/runtime-retain-desktop-1.10.0.jar",
-        "hash": "463ee9c1e93d1b913458bfecc96d128a3574a802f41c8c9781d7320c3b55ed8b",
-        "path": "androidx/compose/runtime/runtime-retain-desktop/1.10.0/runtime-retain-desktop-1.10.0.jar"
+        "url": "androidx/lifecycle/lifecycle-common-jvm/2.8.5/lifecycle-common-jvm-2.8.5.jar",
+        "hash": "61c873a7327c946ec033c310bb98f3f92eeabcede0e1a5200ab8a1896483c7bf",
+        "path": "androidx/lifecycle/lifecycle-common-jvm/2.8.5/lifecycle-common-jvm-2.8.5.jar"
     },
     {
-        "url": "androidx/compose/runtime/runtime-saveable-desktop/1.10.0/runtime-saveable-desktop-1.10.0.jar",
-        "hash": "ef24e24cc8c9c3b9871007fbdf589ed9aaaecf95979a66b7484806f9f0e24d91",
-        "path": "androidx/compose/runtime/runtime-saveable-desktop/1.10.0/runtime-saveable-desktop-1.10.0.jar"
+        "url": "androidx/lifecycle/lifecycle-common-jvm/2.8.5/lifecycle-common-jvm-2.8.5.jar",
+        "hash": "61c873a7327c946ec033c310bb98f3f92eeabcede0e1a5200ab8a1896483c7bf",
+        "path": "androidx/lifecycle/lifecycle-common-jvm/2.8.5/lifecycle-common-jvm-2.8.5.jar"
     },
     {
-        "url": "androidx/lifecycle/lifecycle-common-jvm/2.9.4/lifecycle-common-jvm-2.9.4.jar",
-        "hash": "37d89b2101f074ac6c260917dabb185607645ee200aa3018c7c5bde70edcf184",
-        "path": "androidx/lifecycle/lifecycle-common-jvm/2.9.4/lifecycle-common-jvm-2.9.4.jar"
+        "url": "androidx/lifecycle/lifecycle-runtime-compose-desktop/2.10.0-alpha03/lifecycle-runtime-compose-desktop-2.10.0-alpha03.jar",
+        "hash": "e94bbf91ffb5d715b8c759290951d638d73eef8fd1248a29a032bbdc9a6507c0",
+        "path": "androidx/lifecycle/lifecycle-runtime-compose-desktop/2.10.0-alpha03/lifecycle-runtime-compose-desktop-2.10.0-alpha03.jar"
     },
     {
-        "url": "androidx/lifecycle/lifecycle-runtime-compose-desktop/2.9.4/lifecycle-runtime-compose-desktop-2.9.4.jar",
-        "hash": "d25c083df93da718a1876a3293bd15f7dc7a811e998735943bce590683a57835",
-        "path": "androidx/lifecycle/lifecycle-runtime-compose-desktop/2.9.4/lifecycle-runtime-compose-desktop-2.9.4.jar"
+        "url": "androidx/lifecycle/lifecycle-runtime-desktop/2.10.0-alpha03/lifecycle-runtime-desktop-2.10.0-alpha03.jar",
+        "hash": "70634adb54f9268685e45226e386a9f3856a2568dfc3de2db49b6b4c75c831fe",
+        "path": "androidx/lifecycle/lifecycle-runtime-desktop/2.10.0-alpha03/lifecycle-runtime-desktop-2.10.0-alpha03.jar"
     },
     {
-        "url": "androidx/lifecycle/lifecycle-runtime-desktop/2.9.4/lifecycle-runtime-desktop-2.9.4.jar",
-        "hash": "2fb49f76d1021792fb359e0a9246c1509f2f5b555f0a46591d24d58deb68bd5c",
-        "path": "androidx/lifecycle/lifecycle-runtime-desktop/2.9.4/lifecycle-runtime-desktop-2.9.4.jar"
+        "url": "androidx/lifecycle/lifecycle-runtime-desktop/2.8.5/lifecycle-runtime-desktop-2.8.5.jar",
+        "hash": "10bfe53bb2752f967751a5102cdb785eeea54e1d4df6bde88fb0f50b0a49156c",
+        "path": "androidx/lifecycle/lifecycle-runtime-desktop/2.8.5/lifecycle-runtime-desktop-2.8.5.jar"
     },
     {
-        "url": "androidx/lifecycle/lifecycle-viewmodel-desktop/2.9.4/lifecycle-viewmodel-desktop-2.9.4.jar",
-        "hash": "98f816be6869407c87d46058756f97780fa6c6cf61acdba97216f413731af15d",
-        "path": "androidx/lifecycle/lifecycle-viewmodel-desktop/2.9.4/lifecycle-viewmodel-desktop-2.9.4.jar"
+        "url": "androidx/lifecycle/lifecycle-runtime-desktop/2.8.5/lifecycle-runtime-desktop-2.8.5.jar",
+        "hash": "10bfe53bb2752f967751a5102cdb785eeea54e1d4df6bde88fb0f50b0a49156c",
+        "path": "androidx/lifecycle/lifecycle-runtime-desktop/2.8.5/lifecycle-runtime-desktop-2.8.5.jar"
     },
     {
-        "url": "androidx/lifecycle/lifecycle-viewmodel-savedstate-desktop/2.9.4/lifecycle-viewmodel-savedstate-desktop-2.9.4.jar",
-        "hash": "3e0b44e2514eafdd6938d5457d9f46e4785077c45d3b4364b5c23c4dcb93efd3",
-        "path": "androidx/lifecycle/lifecycle-viewmodel-savedstate-desktop/2.9.4/lifecycle-viewmodel-savedstate-desktop-2.9.4.jar"
+        "url": "androidx/lifecycle/lifecycle-viewmodel-desktop/2.10.0-alpha03/lifecycle-viewmodel-desktop-2.10.0-alpha03.jar",
+        "hash": "2a8f84ee79b911fab52ca9b05ce9c29be0d549190104d76c0ff872fbc35973c2",
+        "path": "androidx/lifecycle/lifecycle-viewmodel-desktop/2.10.0-alpha03/lifecycle-viewmodel-desktop-2.10.0-alpha03.jar"
     },
     {
-        "url": "androidx/navigationevent/navigationevent-desktop/1.0.1/navigationevent-desktop-1.0.1.jar",
-        "hash": "43deeb5774fd737fa945e09a47f93b6f1a508d17fac8f3b65f1c863e7f7d0660",
-        "path": "androidx/navigationevent/navigationevent-desktop/1.0.1/navigationevent-desktop-1.0.1.jar"
+        "url": "androidx/lifecycle/lifecycle-viewmodel-desktop/2.8.5/lifecycle-viewmodel-desktop-2.8.5.jar",
+        "hash": "21ec0e77dc02ed0d6bfe6f3cba7f43e25400446d89ded8568ee165437e0c1922",
+        "path": "androidx/lifecycle/lifecycle-viewmodel-desktop/2.8.5/lifecycle-viewmodel-desktop-2.8.5.jar"
     },
     {
-        "url": "androidx/savedstate/savedstate-compose-desktop/1.3.2/savedstate-compose-desktop-1.3.2.jar",
-        "hash": "4a94787a6e5bcfe143390a4f2737d4425d2ea867f2b34a847de6cda3c6ccc58a",
-        "path": "androidx/savedstate/savedstate-compose-desktop/1.3.2/savedstate-compose-desktop-1.3.2.jar"
+        "url": "androidx/lifecycle/lifecycle-viewmodel-desktop/2.8.5/lifecycle-viewmodel-desktop-2.8.5.jar",
+        "hash": "21ec0e77dc02ed0d6bfe6f3cba7f43e25400446d89ded8568ee165437e0c1922",
+        "path": "androidx/lifecycle/lifecycle-viewmodel-desktop/2.8.5/lifecycle-viewmodel-desktop-2.8.5.jar"
     },
     {
-        "url": "androidx/savedstate/savedstate-desktop/1.3.2/savedstate-desktop-1.3.2.jar",
-        "hash": "c5c89062ba8402b8f8657efd54db1ff192f91ca95fae59c3b418fbc477c3e3ea",
-        "path": "androidx/savedstate/savedstate-desktop/1.3.2/savedstate-desktop-1.3.2.jar"
+        "url": "androidx/lifecycle/lifecycle-viewmodel-savedstate-desktop/2.10.0-alpha03/lifecycle-viewmodel-savedstate-desktop-2.10.0-alpha03.jar",
+        "hash": "8b3ba228bfad901f84d3ed8da538967732038c082eb3caace9dc0a4e26f3b710",
+        "path": "androidx/lifecycle/lifecycle-viewmodel-savedstate-desktop/2.10.0-alpha03/lifecycle-viewmodel-savedstate-desktop-2.10.0-alpha03.jar"
+    },
+    {
+        "url": "androidx/savedstate/savedstate-compose-desktop/1.4.0-alpha03/savedstate-compose-desktop-1.4.0-alpha03.jar",
+        "hash": "c02a98b0c2b35cdde245c0bfe6e7ff453c7b6d06a5eb8681d25b7f54b874ea48",
+        "path": "androidx/savedstate/savedstate-compose-desktop/1.4.0-alpha03/savedstate-compose-desktop-1.4.0-alpha03.jar"
+    },
+    {
+        "url": "androidx/savedstate/savedstate-desktop/1.4.0-alpha03/savedstate-desktop-1.4.0-alpha03.jar",
+        "hash": "4e1df5fb25533ec4eb54b3aafbcd206782fa8c7633ffd9b5aac440858e92f531",
+        "path": "androidx/savedstate/savedstate-desktop/1.4.0-alpha03/savedstate-desktop-1.4.0-alpha03.jar"
     },
     {
         "url": "aopalliance/aopalliance/1.0/aopalliance-1.0.jar",
@@ -644,11 +614,6 @@
         "hash": "deeac157c8de6822878d85d0c7bc8467a19cc8484d37788f7804f039dde280b1",
         "path": "com/beust/jcommander/1.82/jcommander-1.82.jar"
     },
-    {
-        "url": "com/carrotsearch/hppc/0.8.2/hppc-0.8.2.jar",
-        "hash": "97e45d4e0106d98dd3e76d9610e0bd3895409bd1ab1ed189855b05af0571025e",
-        "path": "com/carrotsearch/hppc/0.8.2/hppc-0.8.2.jar"
-    },
     {
         "url": "com/carrotsearch/hppc/0.9.1/hppc-0.9.1.jar",
         "hash": "d58706a2be60c972452550cdba79870bf481447c50eb718308e33a6ba45c65ec",
@@ -674,31 +639,16 @@
         "hash": "28829eebb36863b058108fa1b9b8b5cfb94c1871346e4a4f73e69e1fe0a5f0f6",
         "path": "com/fasterxml/aalto-xml/1.3.3/aalto-xml-1.3.3.jar"
     },
-    {
-        "url": "com/fasterxml/jackson/core/jackson-annotations/2.18.0/jackson-annotations-2.18.0.jar",
-        "hash": "a09367d2eeb526873abf737ff754c5085f82073a382ee72c3bbe15412217671f",
-        "path": "com/fasterxml/jackson/core/jackson-annotations/2.18.0/jackson-annotations-2.18.0.jar"
-    },
     {
         "url": "com/fasterxml/jackson/core/jackson-annotations/2.19.0/jackson-annotations-2.19.0.jar",
         "hash": "ead60e9cac0e42b57092b9e2d087ff43536e9477d4486ba393037a8cc156cda7",
         "path": "com/fasterxml/jackson/core/jackson-annotations/2.19.0/jackson-annotations-2.19.0.jar"
     },
-    {
-        "url": "com/fasterxml/jackson/core/jackson-core/2.18.0/jackson-core-2.18.0.jar",
-        "hash": "215bbd7c8fd65be504cb92ff3aa1c4b790fc7b14cca72f4546aac4143c101bb5",
-        "path": "com/fasterxml/jackson/core/jackson-core/2.18.0/jackson-core-2.18.0.jar"
-    },
     {
         "url": "com/fasterxml/jackson/core/jackson-core/2.19.0/jackson-core-2.19.0.jar",
         "hash": "da8e859bac94874528116a25f20c68560e4287acbf27628711b8a4f96b028430",
         "path": "com/fasterxml/jackson/core/jackson-core/2.19.0/jackson-core-2.19.0.jar"
     },
-    {
-        "url": "com/fasterxml/jackson/core/jackson-databind/2.18.0/jackson-databind-2.18.0.jar",
-        "hash": "2bf1927b7f3224683ed0157a1ec3b0ede75179da3e597d78c572d56ed00f9f3c",
-        "path": "com/fasterxml/jackson/core/jackson-databind/2.18.0/jackson-databind-2.18.0.jar"
-    },
     {
         "url": "com/fasterxml/jackson/core/jackson-databind/2.19.0/jackson-databind-2.19.0.jar",
         "hash": "ceda311f476c3b18e1d2b240c94e2dcb9c8d44e70f8afa9facab88bac4ddc03a",
@@ -819,16 +769,6 @@
         "hash": "da76eba4122036f4372008564b0db192c8649a57c7a896ae565a1adfcc31f0b0",
         "path": "com/github/weisj/jsvg/1.3.0-jb.8/jsvg-1.3.0-jb.8.jar"
     },
-    {
-        "url": "com/gitlab/dumonts/hunspell/2.1.2/hunspell-2.1.2.jar",
-        "hash": "973329ae3a43d35dacd618b93a5773a0a9210c8bf2b58a6b2d2a1e1c9f0389e9",
-        "path": "com/gitlab/dumonts/hunspell/2.1.2/hunspell-2.1.2.jar"
-    },
-    {
-        "url": "com/google/android/annotations/4.1.1.4/annotations-4.1.1.4.jar",
-        "hash": "ba734e1e84c09d615af6a09d33034b4f0442f8772dec120efb376d86a565ae15",
-        "path": "com/google/android/annotations/4.1.1.4/annotations-4.1.1.4.jar"
-    },
     {
         "url": "com/google/android/annotations/4.1.1.4/annotations-4.1.1.4.jar",
         "hash": "ba734e1e84c09d615af6a09d33034b4f0442f8772dec120efb376d86a565ae15",
@@ -839,16 +779,6 @@
         "hash": "0b27938f3d28ccd6884945d7e4f75f4e26a677bbf3cd39bbcb694f130f782aa9",
         "path": "com/google/api/grpc/proto-google-common-protos/2.51.0/proto-google-common-protos-2.51.0.jar"
     },
-    {
-        "url": "com/google/api/grpc/proto-google-common-protos/2.59.2/proto-google-common-protos-2.59.2.jar",
-        "hash": "9407f50aef5d1cb12675c170fa64ee216023eefca49f8f5eac45124f23a6cb29",
-        "path": "com/google/api/grpc/proto-google-common-protos/2.59.2/proto-google-common-protos-2.59.2.jar"
-    },
-    {
-        "url": "com/google/code/findbugs/jsr305/3.0.2/jsr305-3.0.2.jar",
-        "hash": "766ad2a0783f2687962c8ad74ceecc38a28b9f72a2d085ee438b7813e928d0c7",
-        "path": "com/google/code/findbugs/jsr305/3.0.2/jsr305-3.0.2.jar"
-    },
     {
         "url": "com/google/code/findbugs/jsr305/3.0.2/jsr305-3.0.2.jar",
         "hash": "766ad2a0783f2687962c8ad74ceecc38a28b9f72a2d085ee438b7813e928d0c7",
@@ -879,11 +809,6 @@
         "hash": "766ad2a0783f2687962c8ad74ceecc38a28b9f72a2d085ee438b7813e928d0c7",
         "path": "com/google/code/findbugs/jsr305/3.0.2/jsr305-3.0.2.jar"
     },
-    {
-        "url": "com/google/code/gson/gson/2.11.0/gson-2.11.0.jar",
-        "hash": "57928d6e5a6edeb2abd3770a8f95ba44dce45f3b23b7a9dc2b309c581552a78b",
-        "path": "com/google/code/gson/gson/2.11.0/gson-2.11.0.jar"
-    },
     {
         "url": "com/google/code/gson/gson/2.13.1/gson-2.13.1.jar",
         "hash": "94855942d4992f112946d3de1c334e709237b8126d8130bf07807c018a4a2120",
@@ -919,16 +844,6 @@
         "hash": "03d0329547c13da9e17c634d1049ea2ead093925e290567e1a364fd6b1fc7ff8",
         "path": "com/google/errorprone/error_prone_annotations/2.1.3/error_prone_annotations-2.1.3.jar"
     },
-    {
-        "url": "com/google/errorprone/error_prone_annotations/2.28.0/error_prone_annotations-2.28.0.jar",
-        "hash": "f3fc8a3a0a4020706a373b00e7f57c2512dd26d1f83d28c7d38768f8682b231e",
-        "path": "com/google/errorprone/error_prone_annotations/2.28.0/error_prone_annotations-2.28.0.jar"
-    },
-    {
-        "url": "com/google/guava/failureaccess/1.0.2/failureaccess-1.0.2.jar",
-        "hash": "8a8f81cf9b359e3f6dfa691a1e776985c061ef2f223c9b2c80753e1b458e8064",
-        "path": "com/google/guava/failureaccess/1.0.2/failureaccess-1.0.2.jar"
-    },
     {
         "url": "com/google/guava/failureaccess/1.0.3/failureaccess-1.0.3.jar",
         "hash": "cbfc3906b19b8f55dd7cfd6dfe0aa4532e834250d7f080bd8d211a3e246b59cb",
@@ -984,21 +899,11 @@
         "hash": "f7b8f8fed176b9cf6831b98cb07320d7fbe91d99b29999f752c3821dfe45bdc8",
         "path": "com/google/guava/guava/25.1-android/guava-25.1-android.jar"
     },
-    {
-        "url": "com/google/guava/guava/33.3.1-jre/guava-33.3.1-jre.jar",
-        "hash": "4bf0e2c5af8e4525c96e8fde17a4f7307f97f8478f11c4c8e35a0e3298ae4e90",
-        "path": "com/google/guava/guava/33.3.1-jre/guava-33.3.1-jre.jar"
-    },
     {
         "url": "com/google/guava/guava/33.4.8-jre/guava-33.4.8-jre.jar",
         "hash": "f3d7f57f67fd622f4d468dfdd692b3a5e3909246c28017ac3263405f0fe617ed",
         "path": "com/google/guava/guava/33.4.8-jre/guava-33.4.8-jre.jar"
     },
-    {
-        "url": "com/google/guava/listenablefuture/9999.0-empty-to-avoid-conflict-with-guava/listenablefuture-9999.0-empty-to-avoid-conflict-with-guava.jar",
-        "hash": "b372a037d4230aa57fbeffdef30fd6123f9c0c2db85d0aced00c91b974f33f99",
-        "path": "com/google/guava/listenablefuture/9999.0-empty-to-avoid-conflict-with-guava/listenablefuture-9999.0-empty-to-avoid-conflict-with-guava.jar"
-    },
     {
         "url": "com/google/inject/guice/4.0/guice-4.0-no_aop.jar",
         "hash": "19393891be59b6feaf7e308bd8a3843b4e552c10cdb687ebffd7695634a250a8",
@@ -1069,11 +974,6 @@
         "hash": "2994a7eb78f2710bd3d3bfb639b2c94e219cedac0d4d084d516e78c16dddecf6",
         "path": "com/google/j2objc/j2objc-annotations/1.1/j2objc-annotations-1.1.jar"
     },
-    {
-        "url": "com/google/j2objc/j2objc-annotations/3.0.0/j2objc-annotations-3.0.0.jar",
-        "hash": "88241573467ddca44ffd4d74aa04c2bbfd11bf7c17e0c342c94c9de7a70a7c64",
-        "path": "com/google/j2objc/j2objc-annotations/3.0.0/j2objc-annotations-3.0.0.jar"
-    },
     {
         "url": "com/google/jimfs/jimfs/1.1/jimfs-1.1.jar",
         "hash": "c4828e28d7c0a930af9387510b3bada7daa5c04d7c25a75c7b8b081f1c257ddd",
@@ -1089,11 +989,6 @@
         "hash": "6ba90d0d081c03c5c03d2d41497f75a183da7fb23cc2691f7b782dea77f73d21",
         "path": "com/google/protobuf/protobuf-java/3.24.4-jb.2/protobuf-java-3.24.4-jb.2.jar"
     },
-    {
-        "url": "com/google/protobuf/protobuf-java/3.25.8/protobuf-java-3.25.8.jar",
-        "hash": "72bdb32eb38cafb7dcd288262c29a34d57cba2e19101af9685155ba8c0a56008",
-        "path": "com/google/protobuf/protobuf-java/3.25.8/protobuf-java-3.25.8.jar"
-    },
     {
         "url": "com/google/truth/truth/0.42/truth-0.42.jar",
         "hash": "dd652bdf0c4427c59848ac0340fd6b6d20c2cbfaa3c569a8366604dbcda5214c",
@@ -1134,21 +1029,11 @@
         "hash": "2c8225cd73b2394382b9d0016d9278a00291562224a594eef00c00a6ac50bc04",
         "path": "com/h2database/h2-mvstore/2.3.232/h2-mvstore-2.3.232.jar"
     },
-    {
-        "url": "com/hankcs/aho-corasick-double-array-trie/1.2.2/aho-corasick-double-array-trie-1.2.2.jar",
-        "hash": "cbc79badb1e3d18dd18fdb77850da17d4566371c955e5ae85654b770c6e17858",
-        "path": "com/hankcs/aho-corasick-double-array-trie/1.2.2/aho-corasick-double-array-trie-1.2.2.jar"
-    },
     {
         "url": "com/hankcs/aho-corasick-double-array-trie/1.2.3/aho-corasick-double-array-trie-1.2.3.jar",
         "hash": "564f0fc690d50702a313510b9a72e9505ace6e81108e84f65de4feb0da244eb8",
         "path": "com/hankcs/aho-corasick-double-array-trie/1.2.3/aho-corasick-double-array-trie-1.2.3.jar"
     },
-    {
-        "url": "com/hankcs/hanlp/portable-1.8.2/hanlp-portable-1.8.2.jar",
-        "hash": "f4e8e42211f62dc952a669329f43b78c72927690407b1ccea37448c76f843379",
-        "path": "com/hankcs/hanlp/portable-1.8.2/hanlp-portable-1.8.2.jar"
-    },
     {
         "url": "com/hierynomus/asn-one/0.6.0/asn-one-0.6.0.jar",
         "hash": "e4f70fd92849b52240048b8ebace0c9a17d3bb7b9c882b3c7778cec3458495f5",
@@ -1164,11 +1049,6 @@
         "hash": "b3640b9f416a4411fd33c59abbeea8fd57d024c23e1819bf9673220a97499fe3",
         "path": "com/ibm/icu/icu4j/77.1/icu4j-77.1.jar"
     },
-    {
-        "url": "com/intellij/annotations/12.0/annotations-12.0.jar",
-        "hash": "f8ab13b14be080fe2f617f90e55599760e4a1b4deeea5c595df63d0d6375ed6d",
-        "path": "com/intellij/annotations/12.0/annotations-12.0.jar"
-    },
     {
         "url": "com/intellij/platform/kotlinx-coroutines-core-jvm/1.10.1-intellij-5/kotlinx-coroutines-core-jvm-1.10.1-intellij-5.jar",
         "hash": "e9b7e2b1262fd02fe63b08f636903ff36f453f08ae52190c78e3cbf19d777e42",
@@ -1235,14 +1115,29 @@
         "path": "com/jetbrains/format-ripper/format-ripper/1.2.0/format-ripper-1.2.0.jar"
     },
     {
-        "url": "com/jetbrains/fus/reporting/ap-validation-all/1.0.205/ap-validation-all-1.0.205.jar",
-        "hash": "9921601d14966cf0f9231fd2b92ba9a5b65b02c92a3a9ebc2049c8b2710a2eea",
-        "path": "com/jetbrains/fus/reporting/ap-validation-all/1.0.205/ap-validation-all-1.0.205.jar"
+        "url": "com/jetbrains/fus/reporting/ap-validation/171/ap-validation-171.jar",
+        "hash": "3c8c66663148ac5d2a953cb048a1939b96be543d4612c23e030a7c6fd20390cd",
+        "path": "com/jetbrains/fus/reporting/ap-validation/171/ap-validation-171.jar"
+    },
+    {
+        "url": "com/jetbrains/fus/reporting/configuration/171/configuration-171.jar",
+        "hash": "f138ed43c55cb90192518293a5b46a135221c898b2b05d6c0648645b3d0fac64",
+        "path": "com/jetbrains/fus/reporting/configuration/171/configuration-171.jar"
+    },
+    {
+        "url": "com/jetbrains/fus/reporting/connection-client/171/connection-client-171.jar",
+        "hash": "ca8ebd17e33f333647b905d43fc8cce2ad16abd22bfa99b75cb8a499894648b8",
+        "path": "com/jetbrains/fus/reporting/connection-client/171/connection-client-171.jar"
+    },
+    {
+        "url": "com/jetbrains/fus/reporting/model/171/model-171.jar",
+        "hash": "8aa0be7e7c1a46ef0827d98c026d328a6f9be27aed79b36692a7f38bacd41a6a",
+        "path": "com/jetbrains/fus/reporting/model/171/model-171.jar"
     },
     {
-        "url": "com/jetbrains/fus/reporting/api/1.0.205/api-1.0.205.jar",
-        "hash": "bd122fb2110ec009cf3143aef5e2d473611b5e015c0d2701686eb94200e538ca",
-        "path": "com/jetbrains/fus/reporting/api/1.0.205/api-1.0.205.jar"
+        "url": "com/jetbrains/fus/reporting/serialization-kotlin/171/serialization-kotlin-171.jar",
+        "hash": "83380929b70dc8e25db327be8680438f3d80087962a88f4dcf061c919ba2fc32",
+        "path": "com/jetbrains/fus/reporting/serialization-kotlin/171/serialization-kotlin-171.jar"
     },
     {
         "url": "com/jetbrains/infra/download-pgp-verifier/1.1.4/download-pgp-verifier-1.1.4.jar",
@@ -1349,11 +1244,6 @@
         "hash": "81ad7bfe7e59de4cd047eacf24f979ec47db40eac6afc76e6f10288b456b14b1",
         "path": "com/networknt/json-schema-validator/1.3.1/json-schema-validator-1.3.1.jar"
     },
-    {
-        "url": "com/optimaize/languagedetector/language-detector/0.6/language-detector-0.6.jar",
-        "hash": "f53ecc3d71da9ebc82edd10fb35638d32e8b9d849273dd717a021eca02f2278d",
-        "path": "com/optimaize/languagedetector/language-detector/0.6/language-detector-0.6.jar"
-    },
     {
         "url": "com/pngencoder/pngencoder/0.14.0/pngencoder-0.14.0.jar",
         "hash": "79bf02e8f49833dc3433ae1554999dd375075e5ab13447fc1e558857b51baecc",
@@ -1444,11 +1334,6 @@
         "hash": "02156773e4ae9d048d14a56ad35d644bee9f1052a791d072df3ded3c656e6e1a",
         "path": "com/sun/activation/jakarta.activation/1.2.2/jakarta.activation-1.2.2.jar"
     },
-    {
-        "url": "com/sun/activation/jakarta.activation/1.2.2/jakarta.activation-1.2.2.jar",
-        "hash": "02156773e4ae9d048d14a56ad35d644bee9f1052a791d072df3ded3c656e6e1a",
-        "path": "com/sun/activation/jakarta.activation/1.2.2/jakarta.activation-1.2.2.jar"
-    },
     {
         "url": "com/sun/activation/javax.activation/1.2.0/javax.activation-1.2.0.jar",
         "hash": "993302b16cd7056f21e779cc577d175a810bb4900ef73cd8fbf2b50f928ba9ce",
@@ -1459,21 +1344,6 @@
         "hash": "27d85fc134c9271d5c79d3300fc4669668f017e72409727c428f54f2417f04cd",
         "path": "com/sun/istack/istack-commons-runtime/3.0.12/istack-commons-runtime-3.0.12.jar"
     },
-    {
-        "url": "com/sun/istack/istack-commons-runtime/4.1.2/istack-commons-runtime-4.1.2.jar",
-        "hash": "7fd6792361f4dd00f8c56af4a20cecc0066deea4a8f3dec38348af23fc2296ee",
-        "path": "com/sun/istack/istack-commons-runtime/4.1.2/istack-commons-runtime-4.1.2.jar"
-    },
-    {
-        "url": "com/sun/xml/bind/jaxb-core/2.3.0.1/jaxb-core-2.3.0.1.jar",
-        "hash": "d2ecba63615f317a11fb55c6468f6a9480f6411c10951d9881bafd9a9a8d0467",
-        "path": "com/sun/xml/bind/jaxb-core/2.3.0.1/jaxb-core-2.3.0.1.jar"
-    },
-    {
-        "url": "com/sun/xml/bind/jaxb-impl/2.3.3/jaxb-impl-2.3.3.jar",
-        "hash": "e5178d0c7948247f75a13c689bf36f4d5d4910a121f712aa3b20ae94377069d8",
-        "path": "com/sun/xml/bind/jaxb-impl/2.3.3/jaxb-impl-2.3.3.jar"
-    },
     {
         "url": "com/thoughtworks/qdox/qdox/2.2.0/qdox-2.2.0.jar",
         "hash": "c260c3230b2340af97d54bf01f7f67ebc57c901922736c881bb11cb981302be2",
@@ -1544,11 +1414,6 @@
         "hash": "eeeae917917144a68a741d4c0dff66aa5c5c5fd85593ff217bced3fc8ca783b8",
         "path": "commons-collections/commons-collections/3.2.2/commons-collections-3.2.2.jar"
     },
-    {
-        "url": "commons-digester/commons-digester/2.1/commons-digester-2.1.jar",
-        "hash": "e0b2b980a84fc6533c5ce291f1917b32c507f62bcad64198fff44368c2196a3d",
-        "path": "commons-digester/commons-digester/2.1/commons-digester-2.1.jar"
-    },
     {
         "url": "commons-discovery/commons-discovery/0.4/commons-discovery-0.4.jar",
         "hash": "97d264e2f98821c4cd39eacfd597b4dc7c19d4232cf1f335fc2eab389b2d92fd",
@@ -1589,16 +1454,6 @@
         "hash": "daddea1ea0be0f56978ab3006b8ac92834afeefbd9b7e4e6316fca57df0fa636",
         "path": "commons-logging/commons-logging/1.2/commons-logging-1.2.jar"
     },
-    {
-        "url": "commons-logging/commons-logging/1.3.4/commons-logging-1.3.4.jar",
-        "hash": "bc2dfe32f1ef06509e6a065144c1adf7b420eabf11a87f30bd127f8faa332016",
-        "path": "commons-logging/commons-logging/1.3.4/commons-logging-1.3.4.jar"
-    },
-    {
-        "url": "commons-validator/commons-validator/1.9.0/commons-validator-1.9.0.jar",
-        "hash": "c3c14748e2d78db58df88808740711bd643b32c45ffa7b8a739f00fb467cd7d7",
-        "path": "commons-validator/commons-validator/1.9.0/commons-validator-1.9.0.jar"
-    },
     {
         "url": "completion/ml/python/features/ml-completion-prev-exprs-models/1.11/ml-completion-prev-exprs-models-1.11.jar",
         "hash": "8924b199c8cc52530de2b250670806d8b046fa5ae9d32a9f27a9b224e934a1ad",
@@ -1614,16 +1469,6 @@
         "hash": "56f0b00adb704cbc1e86776b45f6890efe90685ab370a34b5b299593cdcaae22",
         "path": "de/danielnaber/german-pos-dict/1.2.4/german-pos-dict-1.2.4.jar"
     },
-    {
-        "url": "de/danielnaber/german-pos-dict/1.2.4/german-pos-dict-1.2.4.jar",
-        "hash": "56f0b00adb704cbc1e86776b45f6890efe90685ab370a34b5b299593cdcaae22",
-        "path": "de/danielnaber/german-pos-dict/1.2.4/german-pos-dict-1.2.4.jar"
-    },
-    {
-        "url": "de/danielnaber/jwordsplitter/4.7/jwordsplitter-4.7.jar",
-        "hash": "0435e604abe8b4a0b27f568db9349fbe0546df286bbe62f667c9fd9663df71b2",
-        "path": "de/danielnaber/jwordsplitter/4.7/jwordsplitter-4.7.jar"
-    },
     {
         "url": "de/danielnaber/jwordsplitter/4.7/jwordsplitter-4.7.jar",
         "hash": "0435e604abe8b4a0b27f568db9349fbe0546df286bbe62f667c9fd9663df71b2",
@@ -1664,21 +1509,6 @@
         "hash": "33021c9cca70c6292d53ff7dac5d1832d422e986aba52ec998532a5f47f921f8",
         "path": "edu/washington/cs/knowitall/openregex/1.1.1/openregex-1.1.1.jar"
     },
-    {
-        "url": "edu/washington/cs/knowitall/openregex/1.1.1/openregex-1.1.1.jar",
-        "hash": "33021c9cca70c6292d53ff7dac5d1832d422e986aba52ec998532a5f47f921f8",
-        "path": "edu/washington/cs/knowitall/openregex/1.1.1/openregex-1.1.1.jar"
-    },
-    {
-        "url": "edu/washington/cs/knowitall/openregex/1.1.1/openregex-1.1.1.jar",
-        "hash": "33021c9cca70c6292d53ff7dac5d1832d422e986aba52ec998532a5f47f921f8",
-        "path": "edu/washington/cs/knowitall/openregex/1.1.1/openregex-1.1.1.jar"
-    },
-    {
-        "url": "edu/washington/cs/knowitall/openregex/1.1.1/openregex-1.1.1.jar",
-        "hash": "33021c9cca70c6292d53ff7dac5d1832d422e986aba52ec998532a5f47f921f8",
-        "path": "edu/washington/cs/knowitall/openregex/1.1.1/openregex-1.1.1.jar"
-    },
     {
         "url": "info/cukes/cucumber-html/0.2.6/cucumber-html-0.2.6.jar",
         "hash": "e2167e99bdb018576cce9cc0aad154ad995fe67a4b0c36c63344f743865f96e7",
@@ -1939,31 +1769,11 @@
         "hash": "b3ac96dd97acba8318dbe26f6a432d6c6db91c46c780805e8928b8103e5763dc",
         "path": "io/github/detekt/sarif4k/sarif4k-jvm/0.6.0/sarif4k-jvm-0.6.0.jar"
     },
-    {
-        "url": "io/github/java-diff-utils/java-diff-utils/4.12/java-diff-utils-4.12.jar",
-        "hash": "9990a2039778f6b4cc94790141c2868864eacee0620c6c459451121a901cd5b5",
-        "path": "io/github/java-diff-utils/java-diff-utils/4.12/java-diff-utils-4.12.jar"
-    },
     {
         "url": "io/github/oshai/kotlin-logging-jvm/7.0.3/kotlin-logging-jvm-7.0.3.jar",
         "hash": "241daa21665dd0ca55576a4bc4d8e9ace8891ae3c698cc77f13bb4bdac372e94",
         "path": "io/github/oshai/kotlin-logging-jvm/7.0.3/kotlin-logging-jvm-7.0.3.jar"
     },
-    {
-        "url": "io/github/resilience4j/resilience4j-circuitbreaker/1.7.1/resilience4j-circuitbreaker-1.7.1.jar",
-        "hash": "05ae08b684e6245b8d88bcb823dfd0a2994052098226bd1e614fb9828e5d13df",
-        "path": "io/github/resilience4j/resilience4j-circuitbreaker/1.7.1/resilience4j-circuitbreaker-1.7.1.jar"
-    },
-    {
-        "url": "io/github/resilience4j/resilience4j-core/1.7.1/resilience4j-core-1.7.1.jar",
-        "hash": "3153a2c96c3e3b31122a7fa8ca8ea1ab0f305bf82d096c291b7416443fff6491",
-        "path": "io/github/resilience4j/resilience4j-core/1.7.1/resilience4j-core-1.7.1.jar"
-    },
-    {
-        "url": "io/github/resilience4j/resilience4j-micrometer/1.7.1/resilience4j-micrometer-1.7.1.jar",
-        "hash": "71d9be0d10026f2223f2afba5b10d5d1a7b569c6433bbc1fd189ca8817d66d60",
-        "path": "io/github/resilience4j/resilience4j-micrometer/1.7.1/resilience4j-micrometer-1.7.1.jar"
-    },
     {
         "url": "io/github/smiley4/schema-kenerator-core/2.2.0/schema-kenerator-core-2.2.0.jar",
         "hash": "c1c197ed03acaf46773176a001836219b6299fe267dc4751c2c28ae98edfa0f3",
@@ -2134,31 +1944,16 @@
         "hash": "bae13d4e4716a0955d316b5fcb75582504325e5b11ac946b13b64b4fce19bc6e",
         "path": "io/grpc/grpc-api/1.73.0/grpc-api-1.73.0.jar"
     },
-    {
-        "url": "io/grpc/grpc-api/1.75.0/grpc-api-1.75.0.jar",
-        "hash": "7f309616691fa655d02512762049ed18bf4ab2b52ced424cab2f527d0bb8e3fc",
-        "path": "io/grpc/grpc-api/1.75.0/grpc-api-1.75.0.jar"
-    },
     {
         "url": "io/grpc/grpc-context/1.73.0/grpc-context-1.73.0.jar",
         "hash": "d8d6911e225b55501692651272ce961ba5be1f76662ceb7f0aa79ecce8f63f25",
         "path": "io/grpc/grpc-context/1.73.0/grpc-context-1.73.0.jar"
     },
-    {
-        "url": "io/grpc/grpc-context/1.75.0/grpc-context-1.75.0.jar",
-        "hash": "7e1de7847ea621a9ec7cb988a8baa947748d0eaef94bfe457d04d9b57105079f",
-        "path": "io/grpc/grpc-context/1.75.0/grpc-context-1.75.0.jar"
-    },
     {
         "url": "io/grpc/grpc-core/1.73.0/grpc-core-1.73.0.jar",
         "hash": "cffb55f1e7268e160647e88da142c09c6175ff72970c64f7cb411d78eb661663",
         "path": "io/grpc/grpc-core/1.73.0/grpc-core-1.73.0.jar"
     },
-    {
-        "url": "io/grpc/grpc-core/1.75.0/grpc-core-1.75.0.jar",
-        "hash": "f10cdbe558378494e4ffc6b1bb328b8a137f3201d46c8b24f0154eb9e51191a1",
-        "path": "io/grpc/grpc-core/1.75.0/grpc-core-1.75.0.jar"
-    },
     {
         "url": "io/grpc/grpc-inprocess/1.65.1/grpc-inprocess-1.65.1.jar",
         "hash": "6e3b197f5668e26fec19a831d2dd1f6d53b6eb9d4d3978b8ffd4ff68f1aae020",
@@ -2174,51 +1969,26 @@
         "hash": "8328289ba6b73445e982a1cadf8e651ea65354e288c825a43e7c77f16da8a056",
         "path": "io/grpc/grpc-netty-shaded/1.73.0/grpc-netty-shaded-1.73.0.jar"
     },
-    {
-        "url": "io/grpc/grpc-netty-shaded/1.75.0/grpc-netty-shaded-1.75.0.jar",
-        "hash": "d33d47a9720a392512c4e4ceaa17a458a0e3ed6188d17e98d6c4faf0679374d7",
-        "path": "io/grpc/grpc-netty-shaded/1.75.0/grpc-netty-shaded-1.75.0.jar"
-    },
     {
         "url": "io/grpc/grpc-protobuf-lite/1.73.0/grpc-protobuf-lite-1.73.0.jar",
         "hash": "de8ce5309713e72bb57d5ff2dabdb4c173ae4872bd1439b9c3d3f93430b407d9",
         "path": "io/grpc/grpc-protobuf-lite/1.73.0/grpc-protobuf-lite-1.73.0.jar"
     },
-    {
-        "url": "io/grpc/grpc-protobuf-lite/1.75.0/grpc-protobuf-lite-1.75.0.jar",
-        "hash": "60fafc627aa04bcab328dcc9206f0e7aa71d95f1b612774a18272dfe7dc24cf1",
-        "path": "io/grpc/grpc-protobuf-lite/1.75.0/grpc-protobuf-lite-1.75.0.jar"
-    },
     {
         "url": "io/grpc/grpc-protobuf/1.73.0/grpc-protobuf-1.73.0.jar",
         "hash": "5c0ca9e321c02845c47dc6edcef9f22e49015cef7753c54012f5398425163c08",
         "path": "io/grpc/grpc-protobuf/1.73.0/grpc-protobuf-1.73.0.jar"
     },
-    {
-        "url": "io/grpc/grpc-protobuf/1.75.0/grpc-protobuf-1.75.0.jar",
-        "hash": "f52b53c349b0776815e437636dff3d3844e9b10cbb25be419a786bf3d6f20269",
-        "path": "io/grpc/grpc-protobuf/1.75.0/grpc-protobuf-1.75.0.jar"
-    },
     {
         "url": "io/grpc/grpc-stub/1.73.0/grpc-stub-1.73.0.jar",
         "hash": "050fe139de47d8937e6b0080e8dff3d0f42df6782f147c10bb298c0e9cd94b2f",
         "path": "io/grpc/grpc-stub/1.73.0/grpc-stub-1.73.0.jar"
     },
-    {
-        "url": "io/grpc/grpc-stub/1.75.0/grpc-stub-1.75.0.jar",
-        "hash": "dc98fe18654206948666e6657e13fe301ad0754751f28c6c10961e1e6c457997",
-        "path": "io/grpc/grpc-stub/1.75.0/grpc-stub-1.75.0.jar"
-    },
     {
         "url": "io/grpc/grpc-util/1.73.0/grpc-util-1.73.0.jar",
         "hash": "b7df6cbcc30b7a3219f06483a9a9d320a431beda8a1ace5b16d879f84112373f",
         "path": "io/grpc/grpc-util/1.73.0/grpc-util-1.73.0.jar"
     },
-    {
-        "url": "io/grpc/grpc-util/1.75.0/grpc-util-1.75.0.jar",
-        "hash": "92b5a1195dad4cbd7c405b01cbd9fd2dbbd548d13d4cfabf9d2d6a37bad4cb81",
-        "path": "io/grpc/grpc-util/1.75.0/grpc-util-1.75.0.jar"
-    },
     {
         "url": "io/kotest/kotest-assertions-api-jvm/5.5.4/kotest-assertions-api-jvm-5.5.4.jar",
         "hash": "8b1c3e582e2f6f662261f3f45a6d723f3dd8d8b2b0b86a3f7d8e6c966eca0568",
@@ -2614,16 +2384,6 @@
         "hash": "ef28b4f12054ee125765b72fe3230e215a60b73b2ff2072a5c280fcf09329077",
         "path": "io/ktor/ktor-websockets-jvm/3.1.3/ktor-websockets-jvm-3.1.3.jar"
     },
-    {
-        "url": "io/micrometer/micrometer-core/1.7.12/micrometer-core-1.7.12.jar",
-        "hash": "e7137f16fdbb183bf6608403f604036fa53971ca8635947745e8080039ab0533",
-        "path": "io/micrometer/micrometer-core/1.7.12/micrometer-core-1.7.12.jar"
-    },
-    {
-        "url": "io/micrometer/micrometer-registry-prometheus/1.7.12/micrometer-registry-prometheus-1.7.12.jar",
-        "hash": "1fd64ca17b7ec6235dae4bb080283dcd7866e929189d82f5ba8a201e41ca9848",
-        "path": "io/micrometer/micrometer-registry-prometheus/1.7.12/micrometer-registry-prometheus-1.7.12.jar"
-    },
     {
         "url": "io/mockk/mockk-agent-api-jvm/1.14.5/mockk-agent-api-jvm-1.14.5.jar",
         "hash": "a919a8fec03dfb0c084cb43dafcebe2dd9351431c7a08c2fc8147037de1d06b7",
@@ -2675,24 +2435,24 @@
         "path": "io/mockk/mockk/1.14.5/mockk-1.14.5.jar"
     },
     {
-        "url": "io/modelcontextprotocol/kotlin-sdk-client-jvm/0.8.1/kotlin-sdk-client-jvm-0.8.1.jar",
-        "hash": "e88a667c25b8ebb7c81f76dd96cb34ea804754752b5533a842b99d0daea2be99",
-        "path": "io/modelcontextprotocol/kotlin-sdk-client-jvm/0.8.1/kotlin-sdk-client-jvm-0.8.1.jar"
+        "url": "io/modelcontextprotocol/kotlin-sdk-client-jvm/0.7.7/kotlin-sdk-client-jvm-0.7.7.jar",
+        "hash": "9e46aa3b51db4f8f6df635ba52318a8a28dec3c9ab226912267e8aaf7acdfbc7",
+        "path": "io/modelcontextprotocol/kotlin-sdk-client-jvm/0.7.7/kotlin-sdk-client-jvm-0.7.7.jar"
     },
     {
-        "url": "io/modelcontextprotocol/kotlin-sdk-core-jvm/0.8.1/kotlin-sdk-core-jvm-0.8.1.jar",
-        "hash": "dd9a13ba6b0803040b6fea56b6db66bc9c4f31dacf678dac642aaaff8d88a543",
-        "path": "io/modelcontextprotocol/kotlin-sdk-core-jvm/0.8.1/kotlin-sdk-core-jvm-0.8.1.jar"
+        "url": "io/modelcontextprotocol/kotlin-sdk-core-jvm/0.7.7/kotlin-sdk-core-jvm-0.7.7.jar",
+        "hash": "33d9417ab21ac60413d64f2b1d0075df42c6212ac1016a4817d67f8ee41c7c43",
+        "path": "io/modelcontextprotocol/kotlin-sdk-core-jvm/0.7.7/kotlin-sdk-core-jvm-0.7.7.jar"
     },
     {
-        "url": "io/modelcontextprotocol/kotlin-sdk-jvm/0.8.1/kotlin-sdk-jvm-0.8.1.jar",
+        "url": "io/modelcontextprotocol/kotlin-sdk-jvm/0.7.7/kotlin-sdk-jvm-0.7.7.jar",
         "hash": "095e5d11868ae359bd640c922c2d1ed7a20ba519496599ee697e81c468761339",
-        "path": "io/modelcontextprotocol/kotlin-sdk-jvm/0.8.1/kotlin-sdk-jvm-0.8.1.jar"
+        "path": "io/modelcontextprotocol/kotlin-sdk-jvm/0.7.7/kotlin-sdk-jvm-0.7.7.jar"
     },
     {
-        "url": "io/modelcontextprotocol/kotlin-sdk-server-jvm/0.8.1/kotlin-sdk-server-jvm-0.8.1.jar",
-        "hash": "6086acf1d65bca24de344b493e3fc241f0db2b25fa0606057eee39e3a2264737",
-        "path": "io/modelcontextprotocol/kotlin-sdk-server-jvm/0.8.1/kotlin-sdk-server-jvm-0.8.1.jar"
+        "url": "io/modelcontextprotocol/kotlin-sdk-server-jvm/0.7.7/kotlin-sdk-server-jvm-0.7.7.jar",
+        "hash": "d4fcb967ca13cae00c6f76b41a974fb76d864e1806d6721d2dfc666480f66f22",
+        "path": "io/modelcontextprotocol/kotlin-sdk-server-jvm/0.7.7/kotlin-sdk-server-jvm-0.7.7.jar"
     },
     {
         "url": "io/netty/netty-all/4.1.117.Final/netty-all-4.1.117.Final.jar",
@@ -2939,21 +2699,11 @@
         "hash": "3ebb866359b8ec9ba06e45eb27b1b88ee84dab7b052c3ddef57a0e5d12433fb5",
         "path": "io/nlopez/compose/rules/detekt/0.4.27/detekt-0.4.27.jar"
     },
-    {
-        "url": "io/opentelemetry/opentelemetry-api/1.42.1/opentelemetry-api-1.42.1.jar",
-        "hash": "6b0f9d067260ea3ed6c3960352b80800b993cb3962fa6fb1b6383cd04c3c0874",
-        "path": "io/opentelemetry/opentelemetry-api/1.42.1/opentelemetry-api-1.42.1.jar"
-    },
     {
         "url": "io/opentelemetry/opentelemetry-api/1.48.0/opentelemetry-api-1.48.0.jar",
         "hash": "8d3781bda58892f7d14216908fc0d1faf6f4e6b806e6e73e23489e41c0ecf012",
         "path": "io/opentelemetry/opentelemetry-api/1.48.0/opentelemetry-api-1.48.0.jar"
     },
-    {
-        "url": "io/opentelemetry/opentelemetry-context/1.42.1/opentelemetry-context-1.42.1.jar",
-        "hash": "fc8f47bc94bec89a3dbdbcf631470fb7fd7d3e628b10d43bc376f17ebde4b405",
-        "path": "io/opentelemetry/opentelemetry-context/1.42.1/opentelemetry-context-1.42.1.jar"
-    },
     {
         "url": "io/opentelemetry/opentelemetry-context/1.48.0/opentelemetry-context-1.48.0.jar",
         "hash": "1fcccff0f8171fe2001a17b99da229c12d0c4edcca617e453460344e92249d42",
@@ -3004,11 +2754,6 @@
         "hash": "668e78642d50709dd147406a197cfdd256b1d5931023a23f4a25ed88154c8089",
         "path": "io/opentelemetry/opentelemetry-sdk/1.48.0/opentelemetry-sdk-1.48.0.jar"
     },
-    {
-        "url": "io/opentelemetry/opentelemetry-semconv/1.30.1-alpha/opentelemetry-semconv-1.30.1-alpha.jar",
-        "hash": "aaa73f6c6a3a67cdc07870387383808826d8dae7a84e47cae182b7a88a08e513",
-        "path": "io/opentelemetry/opentelemetry-semconv/1.30.1-alpha/opentelemetry-semconv-1.30.1-alpha.jar"
-    },
     {
         "url": "io/opentelemetry/semconv/opentelemetry-semconv/1.30.0/opentelemetry-semconv-1.30.0.jar",
         "hash": "99c2478a9b803b7d385d1624d5c1ab6f9a64cac5a2dc00f44a350744a1d858ac",
@@ -3019,61 +2764,16 @@
         "hash": "c7b478503ec524e55df19b424d46d27c8a68aeb801664fadd4f069b71f52d0f6",
         "path": "io/perfmark/perfmark-api/0.27.0/perfmark-api-0.27.0.jar"
     },
-    {
-        "url": "io/perfmark/perfmark-api/0.27.0/perfmark-api-0.27.0.jar",
-        "hash": "c7b478503ec524e55df19b424d46d27c8a68aeb801664fadd4f069b71f52d0f6",
-        "path": "io/perfmark/perfmark-api/0.27.0/perfmark-api-0.27.0.jar"
-    },
-    {
-        "url": "io/prometheus/simpleclient/0.16.0/simpleclient-0.16.0.jar",
-        "hash": "22c374f237f7bc4fdb1f0ec2da379c0ba00e69ad2ffe8b6ade543d73062d377f",
-        "path": "io/prometheus/simpleclient/0.16.0/simpleclient-0.16.0.jar"
-    },
-    {
-        "url": "io/prometheus/simpleclient_common/0.10.0/simpleclient_common-0.10.0.jar",
-        "hash": "8f91f079b6d2e45af3a6ff2ad5cb6c039dce602c51d0923790a32482691e50ff",
-        "path": "io/prometheus/simpleclient_common/0.10.0/simpleclient_common-0.10.0.jar"
-    },
-    {
-        "url": "io/prometheus/simpleclient_guava/0.16.0/simpleclient_guava-0.16.0.jar",
-        "hash": "49959fe20423803b8958fe35ce6cdcc47e58e2251b191ad53eb7ef6fc46c4ae1",
-        "path": "io/prometheus/simpleclient_guava/0.16.0/simpleclient_guava-0.16.0.jar"
-    },
-    {
-        "url": "io/prometheus/simpleclient_tracer_common/0.16.0/simpleclient_tracer_common-0.16.0.jar",
-        "hash": "e84a784ac8e24f182ee62da80b6b5c8140774b75bfa4bf9cc3d3b8390db625f6",
-        "path": "io/prometheus/simpleclient_tracer_common/0.16.0/simpleclient_tracer_common-0.16.0.jar"
-    },
-    {
-        "url": "io/prometheus/simpleclient_tracer_otel/0.16.0/simpleclient_tracer_otel-0.16.0.jar",
-        "hash": "a2a84c59bef3796bb7f9c6f2ae8b7de8b905313ef28180ac3de7ff61dd68df3f",
-        "path": "io/prometheus/simpleclient_tracer_otel/0.16.0/simpleclient_tracer_otel-0.16.0.jar"
-    },
-    {
-        "url": "io/prometheus/simpleclient_tracer_otel_agent/0.16.0/simpleclient_tracer_otel_agent-0.16.0.jar",
-        "hash": "7ad2bb40df74a772d9f5445a3d03579b49d6b37a47d5e90f6cf3f59ecf41ad06",
-        "path": "io/prometheus/simpleclient_tracer_otel_agent/0.16.0/simpleclient_tracer_otel_agent-0.16.0.jar"
-    },
     {
         "url": "io/takari/maven-wrapper/0.5.5/maven-wrapper-0.5.5.jar",
         "hash": "164e026e01338638e3433e4f6efbda52ed9a64a94ced649c3d0bbe02a7c61282",
         "path": "io/takari/maven-wrapper/0.5.5/maven-wrapper-0.5.5.jar"
     },
-    {
-        "url": "io/vavr/vavr-match/0.10.2/vavr-match-0.10.2.jar",
-        "hash": "5d7a9515b05e3291194e04e641acf74a9a544c1caa1e2c24f59a1424c6ec8288",
-        "path": "io/vavr/vavr-match/0.10.2/vavr-match-0.10.2.jar"
-    },
     {
         "url": "io/vavr/vavr-match/0.10.4/vavr-match-0.10.4.jar",
         "hash": "d46f96bf59ccd5800261eec5869a6877ee0a37ea781312e6735be55539f50354",
         "path": "io/vavr/vavr-match/0.10.4/vavr-match-0.10.4.jar"
     },
-    {
-        "url": "io/vavr/vavr/0.10.2/vavr-0.10.2.jar",
-        "hash": "1b2ae46cf352627e05b39ac1f1d3bda7b285a8f643cdc7472aea4aa279492e54",
-        "path": "io/vavr/vavr/0.10.2/vavr-0.10.2.jar"
-    },
     {
         "url": "io/vavr/vavr/0.10.4/vavr-0.10.4.jar",
         "hash": "12622deeea2618b59b284051a9484f1def8ccbebc847c350358f12d325ba9dd5",
@@ -3085,29 +2785,9 @@
         "path": "isorelax/isorelax/20030108/isorelax-20030108.jar"
     },
     {
-        "url": "it/krzeminski/snakeyaml-engine-kmp-jvm/3.1.1/snakeyaml-engine-kmp-jvm-3.1.1.jar",
-        "hash": "733e1347e3ec909e8a7ee199e48a64d0180569461b3bc08c8a6bb1335f5ce1bd",
-        "path": "it/krzeminski/snakeyaml-engine-kmp-jvm/3.1.1/snakeyaml-engine-kmp-jvm-3.1.1.jar"
-    },
-    {
-        "url": "it/unimi/dsi/fastutil-core/8.5.14/fastutil-core-8.5.14.jar",
-        "hash": "8fb6fe5989a32a74df3158fd8d6b91a4dfc44348772a8654c47dcadd1090a4d8",
-        "path": "it/unimi/dsi/fastutil-core/8.5.14/fastutil-core-8.5.14.jar"
-    },
-    {
-        "url": "jakarta/activation/jakarta.activation-api/2.1.3/jakarta.activation-api-2.1.3.jar",
-        "hash": "01b176d718a169263e78290691fc479977186bcc6b333487325084d6586f4627",
-        "path": "jakarta/activation/jakarta.activation-api/2.1.3/jakarta.activation-api-2.1.3.jar"
-    },
-    {
-        "url": "jakarta/xml/bind/jakarta.xml.bind-api/2.3.3/jakarta.xml.bind-api-2.3.3.jar",
-        "hash": "c04539f472e9a6dd0c7685ea82d677282269ab8e7baca2e14500e381e0c6cec5",
-        "path": "jakarta/xml/bind/jakarta.xml.bind-api/2.3.3/jakarta.xml.bind-api-2.3.3.jar"
-    },
-    {
-        "url": "javax/activation/javax.activation-api/1.2.0/javax.activation-api-1.2.0.jar",
-        "hash": "43fdef0b5b6ceb31b0424b208b930c74ab58fac2ceeb7b3f6fd3aeb8b5ca4393",
-        "path": "javax/activation/javax.activation-api/1.2.0/javax.activation-api-1.2.0.jar"
+        "url": "it/krzeminski/snakeyaml-engine-kmp-jvm/3.1.1/snakeyaml-engine-kmp-jvm-3.1.1.jar",
+        "hash": "733e1347e3ec909e8a7ee199e48a64d0180569461b3bc08c8a6bb1335f5ce1bd",
+        "path": "it/krzeminski/snakeyaml-engine-kmp-jvm/3.1.1/snakeyaml-engine-kmp-jvm-3.1.1.jar"
     },
     {
         "url": "javax/annotation/javax.annotation-api/1.2/javax.annotation-api-1.2.jar",
@@ -3119,11 +2799,6 @@
         "hash": "e04ba5195bcd555dc95650f7cc614d151e4bcd52d29a10b8aa2197f3ab89ab9b",
         "path": "javax/annotation/javax.annotation-api/1.3.2/javax.annotation-api-1.3.2.jar"
     },
-    {
-        "url": "javax/annotation/javax.annotation-api/1.3.2/javax.annotation-api-1.3.2.jar",
-        "hash": "e04ba5195bcd555dc95650f7cc614d151e4bcd52d29a10b8aa2197f3ab89ab9b",
-        "path": "javax/annotation/javax.annotation-api/1.3.2/javax.annotation-api-1.3.2.jar"
-    },
     {
         "url": "javax/annotation/jsr250-api/1.0/jsr250-api-1.0.jar",
         "hash": "a1a922d0d9b6d183ed3800dfac01d1e1eb159f0e8c6f94736931c1def54a941f",
@@ -3274,16 +2949,6 @@
         "hash": "35da65fdbd3f9c1fe79cfc8399db975fd97660d8a219febfda9fd1a5fc058f10",
         "path": "javax/measure/unit-api/1.0/unit-api-1.0.jar"
     },
-    {
-        "url": "javax/measure/unit-api/1.0/unit-api-1.0.jar",
-        "hash": "35da65fdbd3f9c1fe79cfc8399db975fd97660d8a219febfda9fd1a5fc058f10",
-        "path": "javax/measure/unit-api/1.0/unit-api-1.0.jar"
-    },
-    {
-        "url": "javax/xml/bind/jaxb-api/2.3.1/jaxb-api-2.3.1.jar",
-        "hash": "88b955a0df57880a26a74708bc34f74dcaf8ebf4e78843a28b50eae945732b06",
-        "path": "javax/xml/bind/jaxb-api/2.3.1/jaxb-api-2.3.1.jar"
-    },
     {
         "url": "javax/xml/bind/jaxb-api/2.3.1/jaxb-api-2.3.1.jar",
         "hash": "88b955a0df57880a26a74708bc34f74dcaf8ebf4e78843a28b50eae945732b06",
@@ -3324,11 +2989,6 @@
         "hash": "8e495b634469d64fb8acfa3495a065cbacc8a0fff55ce1e31007be4c16dc57d3",
         "path": "junit/junit/4.13.2/junit-4.13.2.jar"
     },
-    {
-        "url": "net/arnx/jsonic/1.2.11/jsonic-1.2.11.jar",
-        "hash": "76a787944faab6c9bea64dc78400949027ed6fb686fe9b328d18f949852bc89f",
-        "path": "net/arnx/jsonic/1.2.11/jsonic-1.2.11.jar"
-    },
     {
         "url": "net/bytebuddy/byte-buddy-agent/1.14.12/byte-buddy-agent-1.14.12.jar",
         "hash": "2b309a9300092e0b696f7c471fd51d9969001df784c8ab9f07997437d757ad6d",
@@ -3379,21 +3039,11 @@
         "hash": "4dda1120db856640dbec04140ed23242215a075fe127bdefa0dcfa29fb31267d",
         "path": "net/i2p/crypto/eddsa/0.3.0/eddsa-0.3.0.jar"
     },
-    {
-        "url": "net/java/dev/jna/jna-platform/5.12.1/jna-platform-5.12.1.jar",
-        "hash": "8ce969116cac95bd61b07a8d5e07174b352e63301473caac72c395e3c08488d2",
-        "path": "net/java/dev/jna/jna-platform/5.12.1/jna-platform-5.12.1.jar"
-    },
     {
         "url": "net/java/dev/jna/jna-platform/5.17.0/jna-platform-5.17.0.jar",
         "hash": "b7e3d46c87bad2eb409b0e704916bcd81206168e357312dfddd0e253679cd9e0",
         "path": "net/java/dev/jna/jna-platform/5.17.0/jna-platform-5.17.0.jar"
     },
-    {
-        "url": "net/java/dev/jna/jna/5.12.1/jna-5.12.1.jar",
-        "hash": "91a814ac4f40d60dee91d842e1a8ad874c62197984403d0e3c30d39e55cf53b3",
-        "path": "net/java/dev/jna/jna/5.12.1/jna-5.12.1.jar"
-    },
     {
         "url": "net/java/dev/jna/jna/5.15.0/jna-5.15.0.jar",
         "hash": "a564158d28ab5127fc6a958028ed54279fe0999662c46425b6a3b09a2a52094d",
@@ -3439,11 +3089,6 @@
         "hash": "a134be9884ddfa18304c8e437e64aa598d83ccfa439310029e61ea3fdae8b2ce",
         "path": "net/loomchild/segment/2.0.3/segment-2.0.3.jar"
     },
-    {
-        "url": "net/loomchild/segment/2.0.3/segment-2.0.3.jar",
-        "hash": "a134be9884ddfa18304c8e437e64aa598d83ccfa439310029e61ea3fdae8b2ce",
-        "path": "net/loomchild/segment/2.0.3/segment-2.0.3.jar"
-    },
     {
         "url": "net/minidev/accessors-smart/2.5.0/accessors-smart-2.5.0.jar",
         "hash": "12314fc6881d66a413fd66370787adba16e504fbf7e138690b0f3952e3fbd321",
@@ -3509,16 +3154,6 @@
         "hash": "4eeeae8d20c078abb64b015ec158add383ac581571cddc45c68f0c9ae0230720",
         "path": "org/apache/commons/commons-lang3/3.18.0/commons-lang3-3.18.0.jar"
     },
-    {
-        "url": "org/apache/commons/commons-lang3/3.18.0/commons-lang3-3.18.0.jar",
-        "hash": "4eeeae8d20c078abb64b015ec158add383ac581571cddc45c68f0c9ae0230720",
-        "path": "org/apache/commons/commons-lang3/3.18.0/commons-lang3-3.18.0.jar"
-    },
-    {
-        "url": "org/apache/commons/commons-lang3/3.18.0/commons-lang3-3.18.0.jar",
-        "hash": "4eeeae8d20c078abb64b015ec158add383ac581571cddc45c68f0c9ae0230720",
-        "path": "org/apache/commons/commons-lang3/3.18.0/commons-lang3-3.18.0.jar"
-    },
     {
         "url": "org/apache/commons/commons-lang3/3.4/commons-lang3-3.4.jar",
         "hash": "734c8356420cc8e30c795d64fd1fcd5d44ea9d90342a2cc3262c5158fbc6d98b",
@@ -3569,16 +3204,6 @@
         "hash": "1e56d7b058d28b65abd256b8458e3885b674c1d588fa43cd7d1cbb9c7ef2b308",
         "path": "org/apache/commons/commons-math3/3.6.1/commons-math3-3.6.1.jar"
     },
-    {
-        "url": "org/apache/commons/commons-pool2/2.12.0/commons-pool2-2.12.0.jar",
-        "hash": "6d3bd18df8410f3e31b031aca582cc109342358a62a2759ebd0c4cdf30d06f8b",
-        "path": "org/apache/commons/commons-pool2/2.12.0/commons-pool2-2.12.0.jar"
-    },
-    {
-        "url": "org/apache/commons/commons-text/1.12.0/commons-text-1.12.0.jar",
-        "hash": "de023257ff166044a56bd1aa9124e843cd05dac5806cc705a9311f3556d5a15f",
-        "path": "org/apache/commons/commons-text/1.12.0/commons-text-1.12.0.jar"
-    },
     {
         "url": "org/apache/commons/commons-text/1.14.0/commons-text-1.14.0.jar",
         "hash": "121fce2282910c8f0c3ba793a5436b31beb710423cbe2d574a3fb7a73c508e92",
@@ -3629,11 +3254,6 @@
         "hash": "1cdcc5a2d9cf4ffaf12fbf24bc2a18f2469cd295b60470ae8b97d1aa85dbad6f",
         "path": "org/apache/lucene/lucene-analyzers-common/8.11.1/lucene-analyzers-common-8.11.1.jar"
     },
-    {
-        "url": "org/apache/lucene/lucene-backward-codecs/5.5.5/lucene-backward-codecs-5.5.5.jar",
-        "hash": "b62e089f505bc72dd8abb0ad55040604cdd92306e14871d7febcbf947dd9c6e5",
-        "path": "org/apache/lucene/lucene-backward-codecs/5.5.5/lucene-backward-codecs-5.5.5.jar"
-    },
     {
         "url": "org/apache/lucene/lucene-backward-codecs/8.11.1/lucene-backward-codecs-8.11.1.jar",
         "hash": "38e72688eef81efffb9c5ea68918f4d1adb2eb0de64ce6a8222abee036eb63cf",
@@ -3654,11 +3274,6 @@
         "hash": "b85d6c2a6b4c29e90fa7c5d94b21fe796f9c6857870268b56904765126bae718",
         "path": "org/apache/lucene/lucene-core/2.4.1/lucene-core-2.4.1.jar"
     },
-    {
-        "url": "org/apache/lucene/lucene-core/5.5.5/lucene-core-5.5.5.jar",
-        "hash": "8d27a8ab4ee8883282d7713f067e72d1cfde1e88d0f5701a119100ec9e86d7e1",
-        "path": "org/apache/lucene/lucene-core/5.5.5/lucene-core-5.5.5.jar"
-    },
     {
         "url": "org/apache/lucene/lucene-core/8.11.1/lucene-core-8.11.1.jar",
         "hash": "78a61d0b843c1cf1fe5be380a4d3a4c1602d3fbba4ca1185da8797c9bb115483",
@@ -4879,16 +4494,6 @@
         "hash": "f418c519b49470c2ec7024086bf210ba370ff158732368005d3b8cef964d3fff",
         "path": "org/carrot2/morfologik-fsa-builders/2.1.9/morfologik-fsa-builders-2.1.9.jar"
     },
-    {
-        "url": "org/carrot2/morfologik-fsa-builders/2.1.9/morfologik-fsa-builders-2.1.9.jar",
-        "hash": "f418c519b49470c2ec7024086bf210ba370ff158732368005d3b8cef964d3fff",
-        "path": "org/carrot2/morfologik-fsa-builders/2.1.9/morfologik-fsa-builders-2.1.9.jar"
-    },
-    {
-        "url": "org/carrot2/morfologik-fsa/2.1.9/morfologik-fsa-2.1.9.jar",
-        "hash": "1bfefce937df14cc94d32a98ce59c33f4d5b6c0eddbb436b6bfe27ff2120a23d",
-        "path": "org/carrot2/morfologik-fsa/2.1.9/morfologik-fsa-2.1.9.jar"
-    },
     {
         "url": "org/carrot2/morfologik-fsa/2.1.9/morfologik-fsa-2.1.9.jar",
         "hash": "1bfefce937df14cc94d32a98ce59c33f4d5b6c0eddbb436b6bfe27ff2120a23d",
@@ -4899,16 +4504,6 @@
         "hash": "8d2566a216f401380878f25196f84bd351b807b11f18bc71acd1417e04a1ec29",
         "path": "org/carrot2/morfologik-speller/2.1.9/morfologik-speller-2.1.9.jar"
     },
-    {
-        "url": "org/carrot2/morfologik-speller/2.1.9/morfologik-speller-2.1.9.jar",
-        "hash": "8d2566a216f401380878f25196f84bd351b807b11f18bc71acd1417e04a1ec29",
-        "path": "org/carrot2/morfologik-speller/2.1.9/morfologik-speller-2.1.9.jar"
-    },
-    {
-        "url": "org/carrot2/morfologik-stemming/2.1.9/morfologik-stemming-2.1.9.jar",
-        "hash": "6170895b2315b697f4da5630caf57c6c441f1cb419d89d1cb5326b0673293e8a",
-        "path": "org/carrot2/morfologik-stemming/2.1.9/morfologik-stemming-2.1.9.jar"
-    },
     {
         "url": "org/carrot2/morfologik-stemming/2.1.9/morfologik-stemming-2.1.9.jar",
         "hash": "6170895b2315b697f4da5630caf57c6c441f1cb419d89d1cb5326b0673293e8a",
@@ -4939,11 +4534,6 @@
         "hash": "a40b2ce6d8551e5b90b1bf637064303f32944d61b52ab2014e38699df573941b",
         "path": "org/checkerframework/checker-compat-qual/2.0.0/checker-compat-qual-2.0.0.jar"
     },
-    {
-        "url": "org/checkerframework/checker-qual/3.43.0/checker-qual-3.43.0.jar",
-        "hash": "3fbc2e98f05854c3df16df9abaa955b91b15b3ecac33623208ed6424640ef0f6",
-        "path": "org/checkerframework/checker-qual/3.43.0/checker-qual-3.43.0.jar"
-    },
     {
         "url": "org/codehaus/groovy/groovy-ant/3.0.25/groovy-ant-3.0.25.jar",
         "hash": "fd65c1a0cd1c60272b6ed0f45025d7afae8de20b5c11e2a131a7ccb4b0f1f1b2",
@@ -5009,11 +4599,6 @@
         "hash": "c720e6e5bcbe6b2f48ded75a47bccdb763eede79d14330102e0d352e3d89ed92",
         "path": "org/codehaus/mojo/animal-sniffer-annotations/1.24/animal-sniffer-annotations-1.24.jar"
     },
-    {
-        "url": "org/codehaus/mojo/animal-sniffer-annotations/1.24/animal-sniffer-annotations-1.24.jar",
-        "hash": "c720e6e5bcbe6b2f48ded75a47bccdb763eede79d14330102e0d352e3d89ed92",
-        "path": "org/codehaus/mojo/animal-sniffer-annotations/1.24/animal-sniffer-annotations-1.24.jar"
-    },
     {
         "url": "org/codehaus/plexus/plexus-archiver/4.8.0/plexus-archiver-4.8.0.jar",
         "hash": "24513c9bc6d52716f5a22f7ef03e26c310f62ebcde309de9833deac6a4ac32e3",
@@ -5309,6 +4894,16 @@
         "hash": "679338e0b7fc15c02d275d598654b01a149893bc28a87992e90123c8d06af25b",
         "path": "org/commonmark/commonmark/0.24.0/commonmark-0.24.0.jar"
     },
+    {
+        "url": "org/commonmark/commonmark/0.24.0/commonmark-0.24.0.jar",
+        "hash": "679338e0b7fc15c02d275d598654b01a149893bc28a87992e90123c8d06af25b",
+        "path": "org/commonmark/commonmark/0.24.0/commonmark-0.24.0.jar"
+    },
+    {
+        "url": "org/commonmark/commonmark/0.24.0/commonmark-0.24.0.jar",
+        "hash": "679338e0b7fc15c02d275d598654b01a149893bc28a87992e90123c8d06af25b",
+        "path": "org/commonmark/commonmark/0.24.0/commonmark-0.24.0.jar"
+    },
     {
         "url": "org/easymock/easymock/5.6.0/easymock-5.6.0.jar",
         "hash": "63efc00da99774fb0253330ef9b5788b261022ba73f36bf76889ce7edf3d2b31",
@@ -5414,11 +5009,6 @@
         "hash": "9e9a57439a98034732e94d841bb7065b56e3a065654361ca9cc07135e9fbe17c",
         "path": "org/eclipse/aether/aether-util/1.0.2.v20150114/aether-util-1.0.2.v20150114.jar"
     },
-    {
-        "url": "org/eclipse/angus/angus-activation/2.0.2/angus-activation-2.0.2.jar",
-        "hash": "6dd3bcffc22bce83b07376a0e2e094e4964a3195d4118fb43e380ef35436cc1e",
-        "path": "org/eclipse/angus/angus-activation/2.0.2/angus-activation-2.0.2.jar"
-    },
     {
         "url": "org/eclipse/elk/org.eclipse.elk.alg.common.compaction/0.3.0/org.eclipse.elk.alg.common.compaction-0.3.0.jar",
         "hash": "7b5a2c04f1c942af3d8b891a9a535e74cfa45b4151b7835c3e9f63e96ec0332f",
@@ -5599,31 +5189,16 @@
         "hash": "2e5e775a9dc58ffa6bbd6aa6f099d62f8b62dcdeb4c3c3bbbe5cf2301bc2dcc1",
         "path": "org/fusesource/jansi/jansi/2.4.1/jansi-2.4.1.jar"
     },
-    {
-        "url": "org/glassfish/jaxb/jaxb-core/4.0.5/jaxb-core-4.0.5.jar",
-        "hash": "ad3fd9bf00de3eda9859f70b6cfb011e2fe9904804e16a2665092888ece0fdca",
-        "path": "org/glassfish/jaxb/jaxb-core/4.0.5/jaxb-core-4.0.5.jar"
-    },
     {
         "url": "org/glassfish/jaxb/jaxb-runtime/2.3.9/jaxb-runtime-2.3.9.jar",
         "hash": "ba88e5bde7c0d878c3e1f2ec2fcabaf51d201eaf93b3bb9cfecfc1f11b2304d4",
         "path": "org/glassfish/jaxb/jaxb-runtime/2.3.9/jaxb-runtime-2.3.9.jar"
     },
-    {
-        "url": "org/glassfish/jaxb/jaxb-runtime/4.0.5/jaxb-runtime-4.0.5.jar",
-        "hash": "485d8940e76373a7f300815ea5504bf5b726c234425ad30971019d133124cca4",
-        "path": "org/glassfish/jaxb/jaxb-runtime/4.0.5/jaxb-runtime-4.0.5.jar"
-    },
     {
         "url": "org/glassfish/jaxb/txw2/2.3.9/txw2-2.3.9.jar",
         "hash": "973018b87af911ecf6e6d861dd0d6a477e4d8ae6a883ec5d073d3df1330b87f0",
         "path": "org/glassfish/jaxb/txw2/2.3.9/txw2-2.3.9.jar"
     },
-    {
-        "url": "org/glassfish/jaxb/txw2/4.0.5/txw2-4.0.5.jar",
-        "hash": "917355bc451481f30d043b24d123110517966af34383901773882810dca480e5",
-        "path": "org/glassfish/jaxb/txw2/4.0.5/txw2-4.0.5.jar"
-    },
     {
         "url": "org/hamcrest/hamcrest-core/1.3/hamcrest-core-1.3.jar",
         "hash": "66fdef91e9739348df7a096aa384a5685f4e875584cce89386a7a47251c4d8e9",
@@ -5649,11 +5224,6 @@
         "hash": "5e62846a89f05cd78cd9c1a553f340d002458380c320455dd1f8fc5497a8a1c1",
         "path": "org/hamcrest/hamcrest/2.2/hamcrest-2.2.jar"
     },
-    {
-        "url": "org/hdrhistogram/HdrHistogram/2.1.12/HdrHistogram-2.1.12.jar",
-        "hash": "9b47fbae444feaac4b7e04f0ea294569e4bc282bc69d8c2ce2ac3f23577281e2",
-        "path": "org/hdrhistogram/HdrHistogram/2.1.12/HdrHistogram-2.1.12.jar"
-    },
     {
         "url": "org/hdrhistogram/HdrHistogram/2.2.2/HdrHistogram-2.2.2.jar",
         "hash": "22d1d4316c4ec13a68b559e98c8256d69071593731da96136640f864fa14fad8",
@@ -5664,11 +5234,6 @@
         "hash": "6f128a71c5e87a16f810513a73ad3c77d0ee0bb622ee0ce1ead115bccbc76d0a",
         "path": "org/imgscalr/imgscalr-lib/4.2/imgscalr-lib-4.2.jar"
     },
-    {
-        "url": "org/ioperm/morphology-el/1.0.0/morphology-el-1.0.0.jar",
-        "hash": "caa36b7e96fd4c1804b3f4763de803ce87468d86908087087814f7d47caee668",
-        "path": "org/ioperm/morphology-el/1.0.0/morphology-el-1.0.0.jar"
-    },
     {
         "url": "org/jacoco/org.jacoco.agent/0.8.14/org.jacoco.agent-0.8.14.jar",
         "hash": "20be9853385bdfc65a5929643412d09243d14514304b89ba23a265158cc8792b",
@@ -5714,6 +5279,21 @@
         "hash": "e37f9fd2680da69e6e4e0fef6472b53240a935a18804e957ef60ef20f36281de",
         "path": "org/jeasy/easy-random-core/4.2.0/easy-random-core-4.2.0.jar"
     },
+    {
+        "url": "org/jetbrains/androidx/lifecycle/lifecycle-runtime-compose-desktop/2.8.4/lifecycle-runtime-compose-desktop-2.8.4.jar",
+        "hash": "c1e51a246e69e237e87d289be08bebd8d406ffe9ff60a125e8f2072db6119966",
+        "path": "org/jetbrains/androidx/lifecycle/lifecycle-runtime-compose-desktop/2.8.4/lifecycle-runtime-compose-desktop-2.8.4.jar"
+    },
+    {
+        "url": "org/jetbrains/androidx/lifecycle/lifecycle-runtime-compose-desktop/2.8.4/lifecycle-runtime-compose-desktop-2.8.4.jar",
+        "hash": "c1e51a246e69e237e87d289be08bebd8d406ffe9ff60a125e8f2072db6119966",
+        "path": "org/jetbrains/androidx/lifecycle/lifecycle-runtime-compose-desktop/2.8.4/lifecycle-runtime-compose-desktop-2.8.4.jar"
+    },
+    {
+        "url": "org/jetbrains/annotations/13.0/annotations-13.0.jar",
+        "hash": "ace2a10dc8e2d5fd34925ecac03e4988b2c0f851650c94b8cef49ba1bd111478",
+        "path": "org/jetbrains/annotations/13.0/annotations-13.0.jar"
+    },
     {
         "url": "org/jetbrains/annotations/26.0.1/annotations-26.0.1.jar",
         "hash": "2037be378980d3ba9333e97955f3b2cde392aa124d04ca73ce2eee6657199297",
@@ -5730,14 +5310,34 @@
         "path": "org/jetbrains/apple-notary-api-kotlin-client/2.0.1/apple-notary-api-kotlin-client-2.0.1.jar"
     },
     {
-        "url": "org/jetbrains/compose/animation/animation-core-desktop/1.10.0/animation-core-desktop-1.10.0.jar",
-        "hash": "41c0220ddbc55cb897feb0d5816b748f9c11162171f12743c04b50d0d84db628",
-        "path": "org/jetbrains/compose/animation/animation-core-desktop/1.10.0/animation-core-desktop-1.10.0.jar"
+        "url": "org/jetbrains/compose/animation/animation-core-desktop/1.10.0-alpha01/animation-core-desktop-1.10.0-alpha01.jar",
+        "hash": "4819d91d33c771ef6752f4b1ff64fdd1c2b9c6db3f5bb8bafc37df5c2b0331df",
+        "path": "org/jetbrains/compose/animation/animation-core-desktop/1.10.0-alpha01/animation-core-desktop-1.10.0-alpha01.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/animation/animation-core-desktop/1.7.1/animation-core-desktop-1.7.1.jar",
+        "hash": "2b347abf6c48626153a02b70eef6bbe1d3c9527515d6f9f7eceaea3c398533bb",
+        "path": "org/jetbrains/compose/animation/animation-core-desktop/1.7.1/animation-core-desktop-1.7.1.jar"
     },
     {
-        "url": "org/jetbrains/compose/animation/animation-desktop/1.10.0/animation-desktop-1.10.0.jar",
-        "hash": "3ec5254288b1e872263009221f677063ea728f90969598f399a5b02500ebc014",
-        "path": "org/jetbrains/compose/animation/animation-desktop/1.10.0/animation-desktop-1.10.0.jar"
+        "url": "org/jetbrains/compose/animation/animation-core-desktop/1.7.1/animation-core-desktop-1.7.1.jar",
+        "hash": "2b347abf6c48626153a02b70eef6bbe1d3c9527515d6f9f7eceaea3c398533bb",
+        "path": "org/jetbrains/compose/animation/animation-core-desktop/1.7.1/animation-core-desktop-1.7.1.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/animation/animation-desktop/1.10.0-alpha01/animation-desktop-1.10.0-alpha01.jar",
+        "hash": "a2e07e9fd2ea1aff5aecb8b4b7ded4a52cee237188cb64830b84597c9f4af322",
+        "path": "org/jetbrains/compose/animation/animation-desktop/1.10.0-alpha01/animation-desktop-1.10.0-alpha01.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/animation/animation-desktop/1.7.1/animation-desktop-1.7.1.jar",
+        "hash": "474e6bd2a6ac2362e5dabd780f93b852768640aa16403b0fc505da88177f97b3",
+        "path": "org/jetbrains/compose/animation/animation-desktop/1.7.1/animation-desktop-1.7.1.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/animation/animation-desktop/1.7.1/animation-desktop-1.7.1.jar",
+        "hash": "474e6bd2a6ac2362e5dabd780f93b852768640aa16403b0fc505da88177f97b3",
+        "path": "org/jetbrains/compose/animation/animation-desktop/1.7.1/animation-desktop-1.7.1.jar"
     },
     {
         "url": "org/jetbrains/compose/compiler/compiler-hosted/1.5.14/compiler-hosted-1.5.14.jar",
@@ -5745,14 +5345,24 @@
         "path": "org/jetbrains/compose/compiler/compiler-hosted/1.5.14/compiler-hosted-1.5.14.jar"
     },
     {
-        "url": "org/jetbrains/compose/components/components-resources-desktop/1.10.0/components-resources-desktop-1.10.0.jar",
-        "hash": "7dbbe06683befa8110b4ac926a7432b7e2ee446ed156adf55ad17e9c868ae0e2",
-        "path": "org/jetbrains/compose/components/components-resources-desktop/1.10.0/components-resources-desktop-1.10.0.jar"
+        "url": "org/jetbrains/compose/components/components-resources-desktop/1.10.0-alpha01/components-resources-desktop-1.10.0-alpha01.jar",
+        "hash": "efdd4db41e57baa5cd50d679be5a141ddf8ab9ed75f99fdaf9db7277343e3d96",
+        "path": "org/jetbrains/compose/components/components-resources-desktop/1.10.0-alpha01/components-resources-desktop-1.10.0-alpha01.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/components/components-resources-desktop/1.7.1/components-resources-desktop-1.7.1.jar",
+        "hash": "1584b739e8f1869e4f340519dc984d4a44582a80ef323e655999ddb18dd954c2",
+        "path": "org/jetbrains/compose/components/components-resources-desktop/1.7.1/components-resources-desktop-1.7.1.jar"
     },
     {
-        "url": "org/jetbrains/compose/components/components-resources/1.10.0/components-resources-1.10.0.jar",
-        "hash": "7d2f02d5ecc865b8c9b81cc3026db4c0ba2ccf180c1be6844896e56581045b9a",
-        "path": "org/jetbrains/compose/components/components-resources/1.10.0/components-resources-1.10.0.jar"
+        "url": "org/jetbrains/compose/components/components-resources-desktop/1.7.1/components-resources-desktop-1.7.1.jar",
+        "hash": "1584b739e8f1869e4f340519dc984d4a44582a80ef323e655999ddb18dd954c2",
+        "path": "org/jetbrains/compose/components/components-resources-desktop/1.7.1/components-resources-desktop-1.7.1.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/components/components-resources/1.10.0-alpha01/components-resources-1.10.0-alpha01.jar",
+        "hash": "75ed361cabb9ed491c00dadd0784d329ea6433c39d8240df062778c31b509bdb",
+        "path": "org/jetbrains/compose/components/components-resources/1.10.0-alpha01/components-resources-1.10.0-alpha01.jar"
     },
     {
         "url": "org/jetbrains/compose/components/components-ui-tooling-preview-desktop/1.9.0/components-ui-tooling-preview-desktop-1.9.0.jar",
@@ -5760,59 +5370,169 @@
         "path": "org/jetbrains/compose/components/components-ui-tooling-preview-desktop/1.9.0/components-ui-tooling-preview-desktop-1.9.0.jar"
     },
     {
-        "url": "org/jetbrains/compose/foundation/foundation-desktop/1.10.0/foundation-desktop-1.10.0.jar",
-        "hash": "f988ef9d9517dc26b360943349bf1412d5735beb8ecf4f5304f10ecfe6ca05db",
-        "path": "org/jetbrains/compose/foundation/foundation-desktop/1.10.0/foundation-desktop-1.10.0.jar"
+        "url": "org/jetbrains/compose/foundation/foundation-desktop/1.10.0-alpha01/foundation-desktop-1.10.0-alpha01.jar",
+        "hash": "b80d47930826b2f2d68dd98aa320934a1272f78882df602c707f736e38bf5a0f",
+        "path": "org/jetbrains/compose/foundation/foundation-desktop/1.10.0-alpha01/foundation-desktop-1.10.0-alpha01.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/foundation/foundation-desktop/1.7.1/foundation-desktop-1.7.1.jar",
+        "hash": "50df385b328a0ad7a479e690cfe593fbce08ad39ed57916747932956dee07f0b",
+        "path": "org/jetbrains/compose/foundation/foundation-desktop/1.7.1/foundation-desktop-1.7.1.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/foundation/foundation-desktop/1.7.1/foundation-desktop-1.7.1.jar",
+        "hash": "50df385b328a0ad7a479e690cfe593fbce08ad39ed57916747932956dee07f0b",
+        "path": "org/jetbrains/compose/foundation/foundation-desktop/1.7.1/foundation-desktop-1.7.1.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/foundation/foundation-layout-desktop/1.10.0-alpha01/foundation-layout-desktop-1.10.0-alpha01.jar",
+        "hash": "ccfeea9b750eef5b4220afdbb10b61eed074047aa5f377cde9fab8e11dccaab8",
+        "path": "org/jetbrains/compose/foundation/foundation-layout-desktop/1.10.0-alpha01/foundation-layout-desktop-1.10.0-alpha01.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/foundation/foundation-layout-desktop/1.7.1/foundation-layout-desktop-1.7.1.jar",
+        "hash": "d2c867c13ff6632f9880e67dabab2e930007b008b9b22950fc2cc075008eceb6",
+        "path": "org/jetbrains/compose/foundation/foundation-layout-desktop/1.7.1/foundation-layout-desktop-1.7.1.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/foundation/foundation-layout-desktop/1.7.1/foundation-layout-desktop-1.7.1.jar",
+        "hash": "d2c867c13ff6632f9880e67dabab2e930007b008b9b22950fc2cc075008eceb6",
+        "path": "org/jetbrains/compose/foundation/foundation-layout-desktop/1.7.1/foundation-layout-desktop-1.7.1.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/runtime/runtime-desktop/1.7.1/runtime-desktop-1.7.1.jar",
+        "hash": "76e3250547b9ca3cb1a49c272933b25cb3bccbc9ba12775dd6161a63d9aa7cf1",
+        "path": "org/jetbrains/compose/runtime/runtime-desktop/1.7.1/runtime-desktop-1.7.1.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/runtime/runtime-desktop/1.7.1/runtime-desktop-1.7.1.jar",
+        "hash": "76e3250547b9ca3cb1a49c272933b25cb3bccbc9ba12775dd6161a63d9aa7cf1",
+        "path": "org/jetbrains/compose/runtime/runtime-desktop/1.7.1/runtime-desktop-1.7.1.jar"
     },
     {
-        "url": "org/jetbrains/compose/foundation/foundation-layout-desktop/1.10.0/foundation-layout-desktop-1.10.0.jar",
-        "hash": "bd086a9f5ce453967ea1124bb709612bca14a4fbb6522a6023092a8866ee4ef0",
-        "path": "org/jetbrains/compose/foundation/foundation-layout-desktop/1.10.0/foundation-layout-desktop-1.10.0.jar"
+        "url": "org/jetbrains/compose/runtime/runtime-saveable-desktop/1.7.1/runtime-saveable-desktop-1.7.1.jar",
+        "hash": "4306363be90eaabe74b900db4c32ed1f15c7548e5b30a7093c4ee40c436b9b8c",
+        "path": "org/jetbrains/compose/runtime/runtime-saveable-desktop/1.7.1/runtime-saveable-desktop-1.7.1.jar"
     },
     {
-        "url": "org/jetbrains/compose/ui/ui-backhandler-desktop/1.10.0/ui-backhandler-desktop-1.10.0.jar",
-        "hash": "1babf68f5a05cbe1ba8cf934f0e575bb0d0b184444514e6aa7ec1f8004c9ce33",
-        "path": "org/jetbrains/compose/ui/ui-backhandler-desktop/1.10.0/ui-backhandler-desktop-1.10.0.jar"
+        "url": "org/jetbrains/compose/runtime/runtime-saveable-desktop/1.7.1/runtime-saveable-desktop-1.7.1.jar",
+        "hash": "4306363be90eaabe74b900db4c32ed1f15c7548e5b30a7093c4ee40c436b9b8c",
+        "path": "org/jetbrains/compose/runtime/runtime-saveable-desktop/1.7.1/runtime-saveable-desktop-1.7.1.jar"
     },
     {
-        "url": "org/jetbrains/compose/ui/ui-desktop/1.10.0/ui-desktop-1.10.0.jar",
-        "hash": "c699d8571082a7f507fbede0b9d567c661f47013a4f3f9b68109b8a0bd828ea8",
-        "path": "org/jetbrains/compose/ui/ui-desktop/1.10.0/ui-desktop-1.10.0.jar"
+        "url": "org/jetbrains/compose/ui/ui-backhandler-desktop/1.10.0-alpha01/ui-backhandler-desktop-1.10.0-alpha01.jar",
+        "hash": "d4a9d720f194052ffcc64e061115cdee60d92216ec872a4b88afb007b827f96f",
+        "path": "org/jetbrains/compose/ui/ui-backhandler-desktop/1.10.0-alpha01/ui-backhandler-desktop-1.10.0-alpha01.jar"
     },
     {
-        "url": "org/jetbrains/compose/ui/ui-geometry-desktop/1.10.0/ui-geometry-desktop-1.10.0.jar",
-        "hash": "cdbfdabccac8abef2d9bc0420ec0c4be7a880f6d26b2d1cc4e2317c0d252ee27",
-        "path": "org/jetbrains/compose/ui/ui-geometry-desktop/1.10.0/ui-geometry-desktop-1.10.0.jar"
+        "url": "org/jetbrains/compose/ui/ui-desktop/1.10.0-alpha01/ui-desktop-1.10.0-alpha01.jar",
+        "hash": "d8612fa6e3057405c60376a5d82c3f219615ac4b5366a015007e6250c907ddc5",
+        "path": "org/jetbrains/compose/ui/ui-desktop/1.10.0-alpha01/ui-desktop-1.10.0-alpha01.jar"
     },
     {
-        "url": "org/jetbrains/compose/ui/ui-graphics-desktop/1.10.0/ui-graphics-desktop-1.10.0.jar",
-        "hash": "d1710a4a15b115fc4c37878b32b10a476a0ec3b8399fa1fb588181dba83dbdd2",
-        "path": "org/jetbrains/compose/ui/ui-graphics-desktop/1.10.0/ui-graphics-desktop-1.10.0.jar"
+        "url": "org/jetbrains/compose/ui/ui-desktop/1.7.1/ui-desktop-1.7.1.jar",
+        "hash": "40729b9637eac91fd9ba9d10c4cd2eb328bb3116f8097a5b9d3f071971cea022",
+        "path": "org/jetbrains/compose/ui/ui-desktop/1.7.1/ui-desktop-1.7.1.jar"
     },
     {
-        "url": "org/jetbrains/compose/ui/ui-test-desktop/1.10.0/ui-test-desktop-1.10.0.jar",
-        "hash": "b7d61af17254d98ffb858ceb80bd38597c2486eead80c2cfe0a37ba3ee9724b2",
-        "path": "org/jetbrains/compose/ui/ui-test-desktop/1.10.0/ui-test-desktop-1.10.0.jar"
+        "url": "org/jetbrains/compose/ui/ui-desktop/1.7.1/ui-desktop-1.7.1.jar",
+        "hash": "40729b9637eac91fd9ba9d10c4cd2eb328bb3116f8097a5b9d3f071971cea022",
+        "path": "org/jetbrains/compose/ui/ui-desktop/1.7.1/ui-desktop-1.7.1.jar"
     },
     {
-        "url": "org/jetbrains/compose/ui/ui-test-junit4-desktop/1.10.0/ui-test-junit4-desktop-1.10.0.jar",
-        "hash": "de2f63543b8f646b85c789e3bf53121e4e6d89d3c7c0afc0358954cc27316a71",
-        "path": "org/jetbrains/compose/ui/ui-test-junit4-desktop/1.10.0/ui-test-junit4-desktop-1.10.0.jar"
+        "url": "org/jetbrains/compose/ui/ui-geometry-desktop/1.10.0-alpha01/ui-geometry-desktop-1.10.0-alpha01.jar",
+        "hash": "0446895b0adfb065c874e67f52720a32553c366441d77be7928890029dafb575",
+        "path": "org/jetbrains/compose/ui/ui-geometry-desktop/1.10.0-alpha01/ui-geometry-desktop-1.10.0-alpha01.jar"
     },
     {
-        "url": "org/jetbrains/compose/ui/ui-text-desktop/1.10.0/ui-text-desktop-1.10.0.jar",
-        "hash": "6ee18433659f389621386e759217b3ed5ef0f1e22ea177cad705457dc75aa27b",
-        "path": "org/jetbrains/compose/ui/ui-text-desktop/1.10.0/ui-text-desktop-1.10.0.jar"
+        "url": "org/jetbrains/compose/ui/ui-geometry-desktop/1.7.1/ui-geometry-desktop-1.7.1.jar",
+        "hash": "4b86c961c0b4bce7995329fd57d4339ede11cb75d7ec90bc1b9913396addb30f",
+        "path": "org/jetbrains/compose/ui/ui-geometry-desktop/1.7.1/ui-geometry-desktop-1.7.1.jar"
     },
     {
-        "url": "org/jetbrains/compose/ui/ui-unit-desktop/1.10.0/ui-unit-desktop-1.10.0.jar",
-        "hash": "f0f3439928b3d9132f07cb2d7a86091696372ebc8354d16b48830b6ce15e8161",
-        "path": "org/jetbrains/compose/ui/ui-unit-desktop/1.10.0/ui-unit-desktop-1.10.0.jar"
+        "url": "org/jetbrains/compose/ui/ui-geometry-desktop/1.7.1/ui-geometry-desktop-1.7.1.jar",
+        "hash": "4b86c961c0b4bce7995329fd57d4339ede11cb75d7ec90bc1b9913396addb30f",
+        "path": "org/jetbrains/compose/ui/ui-geometry-desktop/1.7.1/ui-geometry-desktop-1.7.1.jar"
     },
     {
-        "url": "org/jetbrains/compose/ui/ui-util-desktop/1.10.0/ui-util-desktop-1.10.0.jar",
-        "hash": "7bfc93a8cad2974cdfd5a2c817e3083e0e3c48ef99e4dbba51eb98a14c92ed2d",
-        "path": "org/jetbrains/compose/ui/ui-util-desktop/1.10.0/ui-util-desktop-1.10.0.jar"
+        "url": "org/jetbrains/compose/ui/ui-graphics-desktop/1.10.0-alpha01/ui-graphics-desktop-1.10.0-alpha01.jar",
+        "hash": "26e91a6cd8b943451d2e8c040386fc06046f0fe81a83ed059521560e3b4a2162",
+        "path": "org/jetbrains/compose/ui/ui-graphics-desktop/1.10.0-alpha01/ui-graphics-desktop-1.10.0-alpha01.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/ui/ui-graphics-desktop/1.7.1/ui-graphics-desktop-1.7.1.jar",
+        "hash": "9109d77cc262f90408169b1ca0ba2d15135b6034e377a80bbf3ec0234954e852",
+        "path": "org/jetbrains/compose/ui/ui-graphics-desktop/1.7.1/ui-graphics-desktop-1.7.1.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/ui/ui-graphics-desktop/1.7.1/ui-graphics-desktop-1.7.1.jar",
+        "hash": "9109d77cc262f90408169b1ca0ba2d15135b6034e377a80bbf3ec0234954e852",
+        "path": "org/jetbrains/compose/ui/ui-graphics-desktop/1.7.1/ui-graphics-desktop-1.7.1.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/ui/ui-test-desktop/1.7.1/ui-test-desktop-1.7.1.jar",
+        "hash": "34dfab5b4fa8b2913f00facdddc049e2fef4b176f8e7cde0ad306485674c3b5c",
+        "path": "org/jetbrains/compose/ui/ui-test-desktop/1.7.1/ui-test-desktop-1.7.1.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/ui/ui-test-desktop/1.9.0-beta03/ui-test-desktop-1.9.0-beta03.jar",
+        "hash": "f25e0e5b778c6cb67c66f5bbb4c327f103ebddeac6ddf09a6f48bc900577e672",
+        "path": "org/jetbrains/compose/ui/ui-test-desktop/1.9.0-beta03/ui-test-desktop-1.9.0-beta03.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/ui/ui-test-junit4-desktop/1.7.1/ui-test-junit4-desktop-1.7.1.jar",
+        "hash": "f1e334b73d49ceab00afe776a4c393de77b4fc805e9ff488dac596a2663b1dc1",
+        "path": "org/jetbrains/compose/ui/ui-test-junit4-desktop/1.7.1/ui-test-junit4-desktop-1.7.1.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/ui/ui-test-junit4-desktop/1.9.0-beta03/ui-test-junit4-desktop-1.9.0-beta03.jar",
+        "hash": "7d1244618abff60a17ba0c596cb13addeff74664acc8400d2b785bbd8ee66b52",
+        "path": "org/jetbrains/compose/ui/ui-test-junit4-desktop/1.9.0-beta03/ui-test-junit4-desktop-1.9.0-beta03.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/ui/ui-text-desktop/1.10.0-alpha01/ui-text-desktop-1.10.0-alpha01.jar",
+        "hash": "8d9b30aa5c5ca09b51b59892343c938726d2b8605fa748e418d4beadbedc160b",
+        "path": "org/jetbrains/compose/ui/ui-text-desktop/1.10.0-alpha01/ui-text-desktop-1.10.0-alpha01.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/ui/ui-text-desktop/1.7.1/ui-text-desktop-1.7.1.jar",
+        "hash": "80e07e4ca739f7b6122f63e9a17e6853b947220ecb1180f8dcaf419d0e468996",
+        "path": "org/jetbrains/compose/ui/ui-text-desktop/1.7.1/ui-text-desktop-1.7.1.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/ui/ui-text-desktop/1.7.1/ui-text-desktop-1.7.1.jar",
+        "hash": "80e07e4ca739f7b6122f63e9a17e6853b947220ecb1180f8dcaf419d0e468996",
+        "path": "org/jetbrains/compose/ui/ui-text-desktop/1.7.1/ui-text-desktop-1.7.1.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/ui/ui-unit-desktop/1.10.0-alpha01/ui-unit-desktop-1.10.0-alpha01.jar",
+        "hash": "689c82faa2a532aa92fe5ac0401302125fa53f4464c80d6bcfd9daabe776096d",
+        "path": "org/jetbrains/compose/ui/ui-unit-desktop/1.10.0-alpha01/ui-unit-desktop-1.10.0-alpha01.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/ui/ui-unit-desktop/1.7.1/ui-unit-desktop-1.7.1.jar",
+        "hash": "598b52e257ed674145694b9790a7383a90fed2ec7154ba09ace4aa983c65b1a2",
+        "path": "org/jetbrains/compose/ui/ui-unit-desktop/1.7.1/ui-unit-desktop-1.7.1.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/ui/ui-unit-desktop/1.7.1/ui-unit-desktop-1.7.1.jar",
+        "hash": "598b52e257ed674145694b9790a7383a90fed2ec7154ba09ace4aa983c65b1a2",
+        "path": "org/jetbrains/compose/ui/ui-unit-desktop/1.7.1/ui-unit-desktop-1.7.1.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/ui/ui-util-desktop/1.10.0-alpha01/ui-util-desktop-1.10.0-alpha01.jar",
+        "hash": "6c046e3a41437eef67856a4a2964d4158401f2849e8e50ef4f9b6e3e6d8343d5",
+        "path": "org/jetbrains/compose/ui/ui-util-desktop/1.10.0-alpha01/ui-util-desktop-1.10.0-alpha01.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/ui/ui-util-desktop/1.7.1/ui-util-desktop-1.7.1.jar",
+        "hash": "161dcc73b929da61cee50045e96fb02f1633c36f18a2ef38b5c2c44c38606b52",
+        "path": "org/jetbrains/compose/ui/ui-util-desktop/1.7.1/ui-util-desktop-1.7.1.jar"
+    },
+    {
+        "url": "org/jetbrains/compose/ui/ui-util-desktop/1.7.1/ui-util-desktop-1.7.1.jar",
+        "hash": "161dcc73b929da61cee50045e96fb02f1633c36f18a2ef38b5c2c44c38606b52",
+        "path": "org/jetbrains/compose/ui/ui-util-desktop/1.7.1/ui-util-desktop-1.7.1.jar"
     },
     {
         "url": "org/jetbrains/dokka/analysis-kotlin-descriptors/2.0.0/analysis-kotlin-descriptors-2.0.0.jar",
@@ -6235,79 +5955,49 @@
         "path": "org/jetbrains/intellij/deps/jcef/jcef/137.0.17-gf354b0e-chromium-137.0.7151.104-api-1.20-253-b13/jcef-137.0.17-gf354b0e-chromium-137.0.7151.104-api-1.20-253-b13.jar"
     },
     {
-        "url": "org/jetbrains/intellij/deps/languagetool/language-be/6.7.20/language-be-6.7.20.jar",
-        "hash": "f24b9d99f0b9dddbe1d63118dce0af30fd32cb6228f949cfbbad9902e2bfa169",
-        "path": "org/jetbrains/intellij/deps/languagetool/language-be/6.7.20/language-be-6.7.20.jar"
-    },
-    {
-        "url": "org/jetbrains/intellij/deps/languagetool/language-de/6.7.20/language-de-6.7.20.jar",
-        "hash": "91d7d42c173b92d918cdf4266f7f6b468726445dca98740976002745ebdd9678",
-        "path": "org/jetbrains/intellij/deps/languagetool/language-de/6.7.20/language-de-6.7.20.jar"
+        "url": "org/jetbrains/intellij/deps/languagetool/language-be/6.7.19/language-be-6.7.19.jar",
+        "hash": "e1112c8cbb7bc83523e2fc057e58b0b48dcdba5cb58e9771639ed2cd735ae4e4",
+        "path": "org/jetbrains/intellij/deps/languagetool/language-be/6.7.19/language-be-6.7.19.jar"
     },
     {
-        "url": "org/jetbrains/intellij/deps/languagetool/language-de/6.7.20/language-de-6.7.20.jar",
-        "hash": "91d7d42c173b92d918cdf4266f7f6b468726445dca98740976002745ebdd9678",
-        "path": "org/jetbrains/intellij/deps/languagetool/language-de/6.7.20/language-de-6.7.20.jar"
+        "url": "org/jetbrains/intellij/deps/languagetool/language-de/6.7.19/language-de-6.7.19.jar",
+        "hash": "3b8fdde02fa7c870daaa0d33d040d00a6dd9a8971e5bf01b3946ff2a9a7b5887",
+        "path": "org/jetbrains/intellij/deps/languagetool/language-de/6.7.19/language-de-6.7.19.jar"
     },
     {
-        "url": "org/jetbrains/intellij/deps/languagetool/language-el/6.7.20/language-el-6.7.20.jar",
-        "hash": "da622c6b8d7581a1ce9d58e3cab8c7e9b6770cbe994bb2982d1d82d743dfc436",
-        "path": "org/jetbrains/intellij/deps/languagetool/language-el/6.7.20/language-el-6.7.20.jar"
+        "url": "org/jetbrains/intellij/deps/languagetool/language-en/6.7.19/language-en-6.7.19.jar",
+        "hash": "4faf190812aff01543fe930c7476db7d21b4a5ac892421c849aa85e090d5dd2b",
+        "path": "org/jetbrains/intellij/deps/languagetool/language-en/6.7.19/language-en-6.7.19.jar"
     },
     {
-        "url": "org/jetbrains/intellij/deps/languagetool/language-en/6.7.20/language-en-6.7.20.jar",
-        "hash": "572cb63055eaa335522e9f3983d457c9acc24672edfc629cc82277d46b455702",
-        "path": "org/jetbrains/intellij/deps/languagetool/language-en/6.7.20/language-en-6.7.20.jar"
+        "url": "org/jetbrains/intellij/deps/languagetool/language-it/6.7.19/language-it-6.7.19.jar",
+        "hash": "66610c22526cae842fbcfc2d64b15b27e1e88f6bd715b8b72d951d60d205e53c",
+        "path": "org/jetbrains/intellij/deps/languagetool/language-it/6.7.19/language-it-6.7.19.jar"
     },
     {
-        "url": "org/jetbrains/intellij/deps/languagetool/language-it/6.7.20/language-it-6.7.20.jar",
-        "hash": "6b25433cf377e3fafce95f772aec21fec29c0267bf1b651834d74309700b34a5",
-        "path": "org/jetbrains/intellij/deps/languagetool/language-it/6.7.20/language-it-6.7.20.jar"
+        "url": "org/jetbrains/intellij/deps/languagetool/language-pt/6.7.19/language-pt-6.7.19.jar",
+        "hash": "15082b699292f1b28756337e3fe46295c556d1e1147bf98d155cca4a08382599",
+        "path": "org/jetbrains/intellij/deps/languagetool/language-pt/6.7.19/language-pt-6.7.19.jar"
     },
     {
-        "url": "org/jetbrains/intellij/deps/languagetool/language-pt/6.7.20/language-pt-6.7.20.jar",
-        "hash": "2878fbeeeff14a74a970a2a1c477a9cd5fd74a432c015ca810a85eaeaa078186",
-        "path": "org/jetbrains/intellij/deps/languagetool/language-pt/6.7.20/language-pt-6.7.20.jar"
+        "url": "org/jetbrains/intellij/deps/languagetool/language-ru/6.7.19/language-ru-6.7.19.jar",
+        "hash": "24e353865ce2862de1cb2468b73f28bb4d7fb996ab480c9a9513999ba2a3252e",
+        "path": "org/jetbrains/intellij/deps/languagetool/language-ru/6.7.19/language-ru-6.7.19.jar"
     },
     {
-        "url": "org/jetbrains/intellij/deps/languagetool/language-ru/6.7.20/language-ru-6.7.20.jar",
-        "hash": "37ee7871b86ded531c364ab448ebf446a1666aef088ecbd35c9bebd25f7239f4",
-        "path": "org/jetbrains/intellij/deps/languagetool/language-ru/6.7.20/language-ru-6.7.20.jar"
+        "url": "org/jetbrains/intellij/deps/languagetool/language-uk/6.7.19/language-uk-6.7.19.jar",
+        "hash": "a02e7a2aced8f3f43244c9b06bdd2ac620ffc76a173dd33c19f79e12a9056660",
+        "path": "org/jetbrains/intellij/deps/languagetool/language-uk/6.7.19/language-uk-6.7.19.jar"
     },
     {
-        "url": "org/jetbrains/intellij/deps/languagetool/language-ru/6.7.20/language-ru-6.7.20.jar",
-        "hash": "37ee7871b86ded531c364ab448ebf446a1666aef088ecbd35c9bebd25f7239f4",
-        "path": "org/jetbrains/intellij/deps/languagetool/language-ru/6.7.20/language-ru-6.7.20.jar"
+        "url": "org/jetbrains/intellij/deps/languagetool/languagetool-core/6.7.19/languagetool-core-6.7.19.jar",
+        "hash": "adafb32cef456d63fbc71cd0e193211a58fb712517ad7fea7f3098e34a184842",
+        "path": "org/jetbrains/intellij/deps/languagetool/languagetool-core/6.7.19/languagetool-core-6.7.19.jar"
     },
     {
-        "url": "org/jetbrains/intellij/deps/languagetool/language-uk/6.7.20/language-uk-6.7.20.jar",
-        "hash": "bc94dd9aaee1f3e076d55bc91872d383cd92c9293cc7efd2e316915690963280",
-        "path": "org/jetbrains/intellij/deps/languagetool/language-uk/6.7.20/language-uk-6.7.20.jar"
-    },
-    {
-        "url": "org/jetbrains/intellij/deps/languagetool/language-uk/6.7.20/language-uk-6.7.20.jar",
-        "hash": "bc94dd9aaee1f3e076d55bc91872d383cd92c9293cc7efd2e316915690963280",
-        "path": "org/jetbrains/intellij/deps/languagetool/language-uk/6.7.20/language-uk-6.7.20.jar"
-    },
-    {
-        "url": "org/jetbrains/intellij/deps/languagetool/language-zh/6.7.20/language-zh-6.7.20.jar",
-        "hash": "c04ded4e5f33399dc14a52e4d4b13d6a4bfaa817f91efb26aaf208a4bbfdb42b",
-        "path": "org/jetbrains/intellij/deps/languagetool/language-zh/6.7.20/language-zh-6.7.20.jar"
-    },
-    {
-        "url": "org/jetbrains/intellij/deps/languagetool/languagetool-core/6.7.20/languagetool-core-6.7.20.jar",
-        "hash": "2ceb4fddcf6e6943e8e418a417caf05affd239c9f7855ba22aa8494aa0668256",
-        "path": "org/jetbrains/intellij/deps/languagetool/languagetool-core/6.7.20/languagetool-core-6.7.20.jar"
-    },
-    {
-        "url": "org/jetbrains/intellij/deps/languagetool/languagetool-core/6.7.20/languagetool-core-6.7.20.jar",
-        "hash": "2ceb4fddcf6e6943e8e418a417caf05affd239c9f7855ba22aa8494aa0668256",
-        "path": "org/jetbrains/intellij/deps/languagetool/languagetool-core/6.7.20/languagetool-core-6.7.20.jar"
-    },
-    {
-        "url": "org/jetbrains/intellij/deps/languagetool/languagetool-core/6.7.20/languagetool-core-6.7.20.jar",
-        "hash": "2ceb4fddcf6e6943e8e418a417caf05affd239c9f7855ba22aa8494aa0668256",
-        "path": "org/jetbrains/intellij/deps/languagetool/languagetool-core/6.7.20/languagetool-core-6.7.20.jar"
+        "url": "org/jetbrains/intellij/deps/languagetool/languagetool-core/6.7.19/languagetool-core-6.7.19.jar",
+        "hash": "adafb32cef456d63fbc71cd0e193211a58fb712517ad7fea7f3098e34a184842",
+        "path": "org/jetbrains/intellij/deps/languagetool/languagetool-core/6.7.19/languagetool-core-6.7.19.jar"
     },
     {
         "url": "org/jetbrains/intellij/deps/org.eclipse.jgit/6.6.1.202309021850-r-jb-202407181518/org.eclipse.jgit-6.6.1.202309021850-r-jb-202407181518.jar",
@@ -6394,6 +6084,11 @@
         "hash": "c5fd725bffab51846bf3c77db1383c60aaaebfe1b7fe2f00d23fe1b7df0a439d",
         "path": "org/jetbrains/intellij/deps/trove4j/1.0.20200330/trove4j-1.0.20200330.jar"
     },
+    {
+        "url": "org/jetbrains/intellij/deps/trove4j/1.0.20200330/trove4j-1.0.20200330.jar",
+        "hash": "c5fd725bffab51846bf3c77db1383c60aaaebfe1b7fe2f00d23fe1b7df0a439d",
+        "path": "org/jetbrains/intellij/deps/trove4j/1.0.20200330/trove4j-1.0.20200330.jar"
+    },
     {
         "url": "org/jetbrains/intellij/deps/trove4j/1.0.20221201/trove4j-1.0.20221201.jar",
         "hash": "3d1ce86790d123de204215c4b2b8896afaed63abfdece24393e2183df5394c32",
@@ -6415,99 +6110,164 @@
         "path": "org/jetbrains/intellij/plugins/structure-intellij/3.316/structure-intellij-3.316.jar"
     },
     {
-        "url": "org/jetbrains/jediterm/jediterm-core/3.61/jediterm-core-3.61.jar",
-        "hash": "7a84af314d92bb8bf16ed6d09ba7ec7f563ebb8ba026001ba84aa88db7bd2636",
-        "path": "org/jetbrains/jediterm/jediterm-core/3.61/jediterm-core-3.61.jar"
+        "url": "org/jetbrains/jediterm/jediterm-core/3.56/jediterm-core-3.56.jar",
+        "hash": "b7a3adfe4502cd8c4e44c88bd45b845733a202660637286a6257cc68bb36498d",
+        "path": "org/jetbrains/jediterm/jediterm-core/3.56/jediterm-core-3.56.jar"
     },
     {
-        "url": "org/jetbrains/jediterm/jediterm-ui/3.61/jediterm-ui-3.61.jar",
-        "hash": "145640c1d64abfd24facb16ccead88ecb4af8a9c6a0b5fd5fc507563cc037edd",
-        "path": "org/jetbrains/jediterm/jediterm-ui/3.61/jediterm-ui-3.61.jar"
+        "url": "org/jetbrains/jediterm/jediterm-ui/3.56/jediterm-ui-3.56.jar",
+        "hash": "782e87c6843f144ed446d6ba6f33b55a6e71f31cf441ad34fdf98508ae1fa6a7",
+        "path": "org/jetbrains/jediterm/jediterm-ui/3.56/jediterm-ui-3.56.jar"
     },
     {
         "url": "org/jetbrains/jetCheck/0.2.2/jetCheck-0.2.2.jar",
         "hash": "c5f95c97171311066a13eb750a6bb999fa7eeb43c1394705034926336c0b7b0f",
         "path": "org/jetbrains/jetCheck/0.2.2/jetCheck-0.2.2.jar"
     },
+    {
+        "url": "org/jetbrains/jewel/jewel-foundation-243/0.27.0/jewel-foundation-243-0.27.0.jar",
+        "hash": "414ecd3268a0cb2d1dfbd49861bf774e6d9e89d665e4bfd4049c09fd020807f0",
+        "path": "org/jetbrains/jewel/jewel-foundation-243/0.27.0/jewel-foundation-243-0.27.0.jar"
+    },
+    {
+        "url": "org/jetbrains/jewel/jewel-foundation-243/0.27.0/jewel-foundation-243-0.27.0.jar",
+        "hash": "414ecd3268a0cb2d1dfbd49861bf774e6d9e89d665e4bfd4049c09fd020807f0",
+        "path": "org/jetbrains/jewel/jewel-foundation-243/0.27.0/jewel-foundation-243-0.27.0.jar"
+    },
+    {
+        "url": "org/jetbrains/jewel/jewel-ide-laf-bridge-242/0.27.0/jewel-ide-laf-bridge-242-0.27.0.jar",
+        "hash": "fb4dda7cb9610f0e0a80765ec6fba97af3c6a228212bb128aeb84e0557db3af8",
+        "path": "org/jetbrains/jewel/jewel-ide-laf-bridge-242/0.27.0/jewel-ide-laf-bridge-242-0.27.0.jar"
+    },
+    {
+        "url": "org/jetbrains/jewel/jewel-ide-laf-bridge-243/0.27.0/jewel-ide-laf-bridge-243-0.27.0.jar",
+        "hash": "b2b988104d5cfb8d3c185e588d73bdb75bb1beea0f74994a7f01e1bbb427d085",
+        "path": "org/jetbrains/jewel/jewel-ide-laf-bridge-243/0.27.0/jewel-ide-laf-bridge-243-0.27.0.jar"
+    },
+    {
+        "url": "org/jetbrains/jewel/jewel-ide-laf-bridge-243/0.27.0/jewel-ide-laf-bridge-243-0.27.0.jar",
+        "hash": "b2b988104d5cfb8d3c185e588d73bdb75bb1beea0f74994a7f01e1bbb427d085",
+        "path": "org/jetbrains/jewel/jewel-ide-laf-bridge-243/0.27.0/jewel-ide-laf-bridge-243-0.27.0.jar"
+    },
+    {
+        "url": "org/jetbrains/jewel/jewel-int-ui-standalone-243/0.27.0/jewel-int-ui-standalone-243-0.27.0.jar",
+        "hash": "8fdf9e0041d62848297eada9c58dfe7cdd93902667a8e654b7d0aaf8b1ba240e",
+        "path": "org/jetbrains/jewel/jewel-int-ui-standalone-243/0.27.0/jewel-int-ui-standalone-243-0.27.0.jar"
+    },
+    {
+        "url": "org/jetbrains/jewel/jewel-markdown-core-242/0.27.0/jewel-markdown-core-242-0.27.0.jar",
+        "hash": "f449e0d45cde9d9bae8df329e8c4a4f23b302d0043892cfe4c095889be9ef8e2",
+        "path": "org/jetbrains/jewel/jewel-markdown-core-242/0.27.0/jewel-markdown-core-242-0.27.0.jar"
+    },
+    {
+        "url": "org/jetbrains/jewel/jewel-markdown-core-243/0.27.0/jewel-markdown-core-243-0.27.0.jar",
+        "hash": "377d9f19ebc66b151b262184bc5bd5047c185087505baf8784e3a05150e6d1ef",
+        "path": "org/jetbrains/jewel/jewel-markdown-core-243/0.27.0/jewel-markdown-core-243-0.27.0.jar"
+    },
+    {
+        "url": "org/jetbrains/jewel/jewel-markdown-ide-laf-bridge-styling-242/0.27.0/jewel-markdown-ide-laf-bridge-styling-242-0.27.0.jar",
+        "hash": "70f7247e1eeb6f4c6ea1564f101d5382fb192fbfde127dbe32808abdeda540b4",
+        "path": "org/jetbrains/jewel/jewel-markdown-ide-laf-bridge-styling-242/0.27.0/jewel-markdown-ide-laf-bridge-styling-242-0.27.0.jar"
+    },
+    {
+        "url": "org/jetbrains/jewel/jewel-markdown-int-ui-standalone-styling-243/0.27.0/jewel-markdown-int-ui-standalone-styling-243-0.27.0.jar",
+        "hash": "de85ba5f961dccd756ce55f093372fc9749cf028b9739db235340d261abddd0a",
+        "path": "org/jetbrains/jewel/jewel-markdown-int-ui-standalone-styling-243/0.27.0/jewel-markdown-int-ui-standalone-styling-243-0.27.0.jar"
+    },
+    {
+        "url": "org/jetbrains/jewel/jewel-ui-243/0.27.0/jewel-ui-243-0.27.0.jar",
+        "hash": "7ebfaa3b64dc0d10d5ba915f50deae5ee89610ef953db263b089c81eed557e66",
+        "path": "org/jetbrains/jewel/jewel-ui-243/0.27.0/jewel-ui-243-0.27.0.jar"
+    },
+    {
+        "url": "org/jetbrains/jewel/jewel-ui-243/0.27.0/jewel-ui-243-0.27.0.jar",
+        "hash": "7ebfaa3b64dc0d10d5ba915f50deae5ee89610ef953db263b089c81eed557e66",
+        "path": "org/jetbrains/jewel/jewel-ui-243/0.27.0/jewel-ui-243-0.27.0.jar"
+    },
     {
         "url": "org/jetbrains/jps/jps-javac-extension/10/jps-javac-extension-10.jar",
         "hash": "86b9d2a2378cff951f3bd0750d56ff4cef64f78dbb33e9f7abd9c7e6e14d99de",
         "path": "org/jetbrains/jps/jps-javac-extension/10/jps-javac-extension-10.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/allopen-compiler-plugin-for-ide/2.3.20-ij253-105/allopen-compiler-plugin-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/allopen-compiler-plugin-for-ide/2.3.0-dev-9992/allopen-compiler-plugin-for-ide-2.3.0-dev-9992.jar",
         "hash": "f7374912dbbcfc18686114a78804a7f4ba91aa54b6f3bf4be10a54bb643f8a61",
-        "path": "org/jetbrains/kotlin/allopen-compiler-plugin-for-ide/2.3.20-ij253-105/allopen-compiler-plugin-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/allopen-compiler-plugin-for-ide/2.3.0-dev-9992/allopen-compiler-plugin-for-ide-2.3.0-dev-9992.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-fe10-for-ide/2.3.20-ij253-105/analysis-api-fe10-for-ide-2.3.20-ij253-105.jar",
-        "hash": "a43d956c010eedbf6df9e7050705c13abade18f3803264ac26cfa3fc00c72dd7",
-        "path": "org/jetbrains/kotlin/analysis-api-fe10-for-ide/2.3.20-ij253-105/analysis-api-fe10-for-ide-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/analysis-api-fe10-for-ide/2.3.0-dev-9992/analysis-api-fe10-for-ide-2.3.0-dev-9992.jar",
+        "hash": "cbf24708e46c2e064a37887d5b53d1234ba2b3c1d285ecc9ba82cb6152076297",
+        "path": "org/jetbrains/kotlin/analysis-api-fe10-for-ide/2.3.0-dev-9992/analysis-api-fe10-for-ide-2.3.0-dev-9992.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-for-ide/2.3.20-ij253-105/analysis-api-for-ide-2.3.20-ij253-105.jar",
-        "hash": "956c4e4e9c423e4a3a4f90a6436aabc6f377765621bfdc9eb862207160216b02",
-        "path": "org/jetbrains/kotlin/analysis-api-for-ide/2.3.20-ij253-105/analysis-api-for-ide-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/analysis-api-for-ide/2.3.0-dev-9992/analysis-api-for-ide-2.3.0-dev-9992.jar",
+        "hash": "47db94b0240122449cb95aa00dd8b9d0722948b81f8390b9d27d38797c0fc784",
+        "path": "org/jetbrains/kotlin/analysis-api-for-ide/2.3.0-dev-9992/analysis-api-for-ide-2.3.0-dev-9992.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-impl-base-for-ide/2.3.20-ij253-105/analysis-api-impl-base-for-ide-2.3.20-ij253-105.jar",
-        "hash": "4954ca1501a0963e7e0ac3c9ef633e1976f795e8c6bf1c52d0a28b08e5751ffb",
-        "path": "org/jetbrains/kotlin/analysis-api-impl-base-for-ide/2.3.20-ij253-105/analysis-api-impl-base-for-ide-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/analysis-api-impl-base-for-ide/2.3.0-dev-9992/analysis-api-impl-base-for-ide-2.3.0-dev-9992.jar",
+        "hash": "d0147e4d12ac4fc651a81b85cc6cc2c60f1deab397ffb1a4d3c2edff77711136",
+        "path": "org/jetbrains/kotlin/analysis-api-impl-base-for-ide/2.3.0-dev-9992/analysis-api-impl-base-for-ide-2.3.0-dev-9992.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-impl-base-tests-for-ide/2.3.20-ij253-105/analysis-api-impl-base-tests-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/analysis-api-impl-base-tests-for-ide/2.3.0-dev-9992/analysis-api-impl-base-tests-for-ide-2.3.0-dev-9992.jar",
         "hash": "c6deada2fac53b8ea6523dbda77597b128006674616f140f04df23264c6d1aa3",
-        "path": "org/jetbrains/kotlin/analysis-api-impl-base-tests-for-ide/2.3.20-ij253-105/analysis-api-impl-base-tests-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/analysis-api-impl-base-tests-for-ide/2.3.0-dev-9992/analysis-api-impl-base-tests-for-ide-2.3.0-dev-9992.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-k2-for-ide/2.3.20-ij253-105/analysis-api-k2-for-ide-2.3.20-ij253-105.jar",
-        "hash": "a2bfd7be2cbb7e2644e32ee44637cb4b2b71b1e711c8d920d9d5e8e98d3b2bbd",
-        "path": "org/jetbrains/kotlin/analysis-api-k2-for-ide/2.3.20-ij253-105/analysis-api-k2-for-ide-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/analysis-api-k2-for-ide/2.3.0-dev-9992/analysis-api-k2-for-ide-2.3.0-dev-9992.jar",
+        "hash": "7fdbe230eae422cec677a358823315996f53853d4b4469e45e1531fb4f4e5245",
+        "path": "org/jetbrains/kotlin/analysis-api-k2-for-ide/2.3.0-dev-9992/analysis-api-k2-for-ide-2.3.0-dev-9992.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-k2-tests-for-ide/2.3.20-ij253-105/analysis-api-k2-tests-for-ide-2.3.20-ij253-105.jar",
-        "hash": "6c86b40290e48e5d05d9a9863a755e3b2441bcf3c2b9b90bcb84552e49aa5683",
-        "path": "org/jetbrains/kotlin/analysis-api-k2-tests-for-ide/2.3.20-ij253-105/analysis-api-k2-tests-for-ide-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/analysis-api-k2-tests-for-ide/2.3.0-dev-9992/analysis-api-k2-tests-for-ide-2.3.0-dev-9992.jar",
+        "hash": "609aa40adf690733d582f48b1da534571faef122ef6653ac97288da48e2c12ec",
+        "path": "org/jetbrains/kotlin/analysis-api-k2-tests-for-ide/2.3.0-dev-9992/analysis-api-k2-tests-for-ide-2.3.0-dev-9992.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-platform-interface-for-ide/2.3.20-ij253-105/analysis-api-platform-interface-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/analysis-api-platform-interface-for-ide/2.3.0-dev-9992/analysis-api-platform-interface-for-ide-2.3.0-dev-9992.jar",
         "hash": "33db5c2be1f298109a32c67efc9ff9f2351812cd18b1d3e3b6142b8c1f6562a0",
-        "path": "org/jetbrains/kotlin/analysis-api-platform-interface-for-ide/2.3.20-ij253-105/analysis-api-platform-interface-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/analysis-api-platform-interface-for-ide/2.3.0-dev-9992/analysis-api-platform-interface-for-ide-2.3.0-dev-9992.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/assignment-compiler-plugin-for-ide/2.3.20-ij253-105/assignment-compiler-plugin-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/assignment-compiler-plugin-for-ide/2.3.0-dev-9992/assignment-compiler-plugin-for-ide-2.3.0-dev-9992.jar",
         "hash": "a1c99ebaca3f02a43d27c295ff6481a860c8e1e9f3b5a67dca2d6a01d5d977e5",
-        "path": "org/jetbrains/kotlin/assignment-compiler-plugin-for-ide/2.3.20-ij253-105/assignment-compiler-plugin-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/assignment-compiler-plugin-for-ide/2.3.0-dev-9992/assignment-compiler-plugin-for-ide-2.3.0-dev-9992.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/compose-compiler-plugin-for-ide/2.3.20-ij253-105/compose-compiler-plugin-for-ide-2.3.20-ij253-105.jar",
-        "hash": "72c22e9d2b44ab4e3c2c7065b6abee94e99a5a4cde0b4559580eb01753b214bf",
-        "path": "org/jetbrains/kotlin/compose-compiler-plugin-for-ide/2.3.20-ij253-105/compose-compiler-plugin-for-ide-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/compose-compiler-plugin-for-ide/2.3.0-dev-9992/compose-compiler-plugin-for-ide-2.3.0-dev-9992.jar",
+        "hash": "84612c6b067f7018325c00975bb49a35e1947d8de1c03009e999b746219105f4",
+        "path": "org/jetbrains/kotlin/compose-compiler-plugin-for-ide/2.3.0-dev-9992/compose-compiler-plugin-for-ide-2.3.0-dev-9992.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/incremental-compilation-impl-tests-for-ide/2.3.20-ij253-105/incremental-compilation-impl-tests-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/incremental-compilation-impl-tests-for-ide/2.3.0-dev-9992/incremental-compilation-impl-tests-for-ide-2.3.0-dev-9992.jar",
         "hash": "9d2369a7e71ff367dbed384ee50976c25743b09e4be68a58f9412ad165d8e0d7",
-        "path": "org/jetbrains/kotlin/incremental-compilation-impl-tests-for-ide/2.3.20-ij253-105/incremental-compilation-impl-tests-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/incremental-compilation-impl-tests-for-ide/2.3.0-dev-9992/incremental-compilation-impl-tests-for-ide-2.3.0-dev-9992.jar"
+    },
+    {
+        "url": "org/jetbrains/kotlin/js-plain-objects-compiler-plugin-for-ide/2.3.0-dev-9992/js-plain-objects-compiler-plugin-for-ide-2.3.0-dev-9992.jar",
+        "hash": "fde628289a120756ea6155cbe76b905e7e800c968404aa20d76382ec0b26cf07",
+        "path": "org/jetbrains/kotlin/js-plain-objects-compiler-plugin-for-ide/2.3.0-dev-9992/js-plain-objects-compiler-plugin-for-ide-2.3.0-dev-9992.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/js-plain-objects-compiler-plugin-for-ide/2.3.20-ij253-105/js-plain-objects-compiler-plugin-for-ide-2.3.20-ij253-105.jar",
-        "hash": "c3c265fa976e6e50758aece13351510a9b9a7f0de3ac476f5de7d617e926d3f4",
-        "path": "org/jetbrains/kotlin/js-plain-objects-compiler-plugin-for-ide/2.3.20-ij253-105/js-plain-objects-compiler-plugin-for-ide-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/kotlin-build-common-tests-for-ide/2.3.0-dev-9992/kotlin-build-common-tests-for-ide-2.3.0-dev-9992.jar",
+        "hash": "c5d0331fb960fbb5e392118d1322e905f37be1b0b0abd6121d06caade7cc9b16",
+        "path": "org/jetbrains/kotlin/kotlin-build-common-tests-for-ide/2.3.0-dev-9992/kotlin-build-common-tests-for-ide-2.3.0-dev-9992.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-build-common-tests-for-ide/2.3.20-ij253-105/kotlin-build-common-tests-for-ide-2.3.20-ij253-105.jar",
-        "hash": "d0d925a63436683c9ba594cdef82902d0186c38b28d40489f358ca94989012f1",
-        "path": "org/jetbrains/kotlin/kotlin-build-common-tests-for-ide/2.3.20-ij253-105/kotlin-build-common-tests-for-ide-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/kotlin-compiler-cli-for-ide/2.3.0-dev-9992/kotlin-compiler-cli-for-ide-2.3.0-dev-9992.jar",
+        "hash": "b347ed2095c9a062aa9c59e8fea5e120b9faf2d9275e079e945bbe88fe73948c",
+        "path": "org/jetbrains/kotlin/kotlin-compiler-cli-for-ide/2.3.0-dev-9992/kotlin-compiler-cli-for-ide-2.3.0-dev-9992.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-compiler-cli-for-ide/2.3.20-ij253-105/kotlin-compiler-cli-for-ide-2.3.20-ij253-105.jar",
-        "hash": "fb52f096c512486941155004f0f90522eda247f61014235860a7d95011600f56",
-        "path": "org/jetbrains/kotlin/kotlin-compiler-cli-for-ide/2.3.20-ij253-105/kotlin-compiler-cli-for-ide-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/kotlin-compiler-common-for-ide/2.3.0-dev-9992/kotlin-compiler-common-for-ide-2.3.0-dev-9992.jar",
+        "hash": "72940058ded3ef1df09e33b9dac5c4c31019b2be95f97fdead1995525d3ff8ca",
+        "path": "org/jetbrains/kotlin/kotlin-compiler-common-for-ide/2.3.0-dev-9992/kotlin-compiler-common-for-ide-2.3.0-dev-9992.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-compiler-common-for-ide/2.3.20-ij253-105/kotlin-compiler-common-for-ide-2.3.20-ij253-105.jar",
-        "hash": "ff3a4d5d35bf75d4381f5bbb9a6c3a923578671b33c3ce9ee3a9f4a244ec7b06",
-        "path": "org/jetbrains/kotlin/kotlin-compiler-common-for-ide/2.3.20-ij253-105/kotlin-compiler-common-for-ide-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/kotlin-compiler-embeddable/2.0.21/kotlin-compiler-embeddable-2.0.21.jar",
+        "hash": "9fa8cdd1de0dccffe154c997d423ec6b5f53cd6d9177e3a77a9b0de03fb1bc81",
+        "path": "org/jetbrains/kotlin/kotlin-compiler-embeddable/2.0.21/kotlin-compiler-embeddable-2.0.21.jar"
     },
     {
         "url": "org/jetbrains/kotlin/kotlin-compiler-embeddable/2.0.21/kotlin-compiler-embeddable-2.0.21.jar",
@@ -6520,24 +6280,24 @@
         "path": "org/jetbrains/kotlin/kotlin-compiler-embeddable/2.0.21/kotlin-compiler-embeddable-2.0.21.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-compiler-fe10-for-ide/2.3.20-ij253-105/kotlin-compiler-fe10-for-ide-2.3.20-ij253-105.jar",
-        "hash": "862a7043999f5212182d41840e25c81f7bb837302d7d7ad1907c82154900ef92",
-        "path": "org/jetbrains/kotlin/kotlin-compiler-fe10-for-ide/2.3.20-ij253-105/kotlin-compiler-fe10-for-ide-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/kotlin-compiler-fe10-for-ide/2.3.0-dev-9992/kotlin-compiler-fe10-for-ide-2.3.0-dev-9992.jar",
+        "hash": "d1f296fae451d3e16f70a6812fe88024132422189a6cb8a74e4f62b1fa5f18fd",
+        "path": "org/jetbrains/kotlin/kotlin-compiler-fe10-for-ide/2.3.0-dev-9992/kotlin-compiler-fe10-for-ide-2.3.0-dev-9992.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-compiler-fir-for-ide/2.3.20-ij253-105/kotlin-compiler-fir-for-ide-2.3.20-ij253-105.jar",
-        "hash": "625870d24e4314d042315c2c3b3afc0d7ec4488185ad28d05113e3d7ebb571b9",
-        "path": "org/jetbrains/kotlin/kotlin-compiler-fir-for-ide/2.3.20-ij253-105/kotlin-compiler-fir-for-ide-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/kotlin-compiler-fir-for-ide/2.3.0-dev-9992/kotlin-compiler-fir-for-ide-2.3.0-dev-9992.jar",
+        "hash": "ad3e5d4b0a05921fd8a5e07617ec772c32f1947102cc60652a244e8b62082518",
+        "path": "org/jetbrains/kotlin/kotlin-compiler-fir-for-ide/2.3.0-dev-9992/kotlin-compiler-fir-for-ide-2.3.0-dev-9992.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-compiler-ir-for-ide/2.3.20-ij253-105/kotlin-compiler-ir-for-ide-2.3.20-ij253-105.jar",
-        "hash": "3e864a41449ef1e2f106473953950d34e6278aa1350b5671357b30e7afbb1be1",
-        "path": "org/jetbrains/kotlin/kotlin-compiler-ir-for-ide/2.3.20-ij253-105/kotlin-compiler-ir-for-ide-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/kotlin-compiler-ir-for-ide/2.3.0-dev-9992/kotlin-compiler-ir-for-ide-2.3.0-dev-9992.jar",
+        "hash": "230f801ec0de74e6363bf7553c71dbf085d1aaaadcf553afd1248ab51fbcfef1",
+        "path": "org/jetbrains/kotlin/kotlin-compiler-ir-for-ide/2.3.0-dev-9992/kotlin-compiler-ir-for-ide-2.3.0-dev-9992.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-compiler-tests-for-ide/2.3.20-ij253-105/kotlin-compiler-tests-for-ide-2.3.20-ij253-105.jar",
-        "hash": "f3e930788cd79cb3e5123b7b95d34ed8dc2deedfd42e9565ba097c953e32674d",
-        "path": "org/jetbrains/kotlin/kotlin-compiler-tests-for-ide/2.3.20-ij253-105/kotlin-compiler-tests-for-ide-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/kotlin-compiler-tests-for-ide/2.3.0-dev-9992/kotlin-compiler-tests-for-ide-2.3.0-dev-9992.jar",
+        "hash": "b8d759abd2cab85931a8dfba1cbacee4b14c7141fe9c2d0b3ff9839dcef0b550",
+        "path": "org/jetbrains/kotlin/kotlin-compiler-tests-for-ide/2.3.0-dev-9992/kotlin-compiler-tests-for-ide-2.3.0-dev-9992.jar"
     },
     {
         "url": "org/jetbrains/kotlin/kotlin-compose-compiler-plugin/2.2.20/kotlin-compose-compiler-plugin-2.2.20.jar",
@@ -6555,9 +6315,14 @@
         "path": "org/jetbrains/kotlin/kotlin-daemon-embeddable/2.0.21/kotlin-daemon-embeddable-2.0.21.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-dataframe-compiler-plugin-for-ide/2.3.20-ij253-105/kotlin-dataframe-compiler-plugin-for-ide-2.3.20-ij253-105.jar",
-        "hash": "5be504a59ebb1faaad1b947e70da101b79554cee42c6f7c4738bffed5babedcf",
-        "path": "org/jetbrains/kotlin/kotlin-dataframe-compiler-plugin-for-ide/2.3.20-ij253-105/kotlin-dataframe-compiler-plugin-for-ide-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/kotlin-daemon-embeddable/2.0.21/kotlin-daemon-embeddable-2.0.21.jar",
+        "hash": "b1a0a73c5022f8dd05a638c6b76b2bd7361818a1f3860ff2644133b1dd2bdb03",
+        "path": "org/jetbrains/kotlin/kotlin-daemon-embeddable/2.0.21/kotlin-daemon-embeddable-2.0.21.jar"
+    },
+    {
+        "url": "org/jetbrains/kotlin/kotlin-dataframe-compiler-plugin-for-ide/2.3.0-dev-9992/kotlin-dataframe-compiler-plugin-for-ide-2.3.0-dev-9992.jar",
+        "hash": "076c66a0899ca0dfaeb18efdf73ca70c0dfbe935a70e7f790e009885b61e56ee",
+        "path": "org/jetbrains/kotlin/kotlin-dataframe-compiler-plugin-for-ide/2.3.0-dev-9992/kotlin-dataframe-compiler-plugin-for-ide-2.3.0-dev-9992.jar"
     },
     {
         "url": "org/jetbrains/kotlin/kotlin-dist-for-ide/2.2.20/kotlin-dist-for-ide-2.2.20.jar",
@@ -6575,14 +6340,14 @@
         "path": "org/jetbrains/kotlin/kotlin-gradle-plugin-idea/1.9.20-dev-8162/kotlin-gradle-plugin-idea-1.9.20-dev-8162.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-gradle-statistics-for-ide/2.3.20-ij253-105/kotlin-gradle-statistics-for-ide-2.3.20-ij253-105.jar",
-        "hash": "5ed51fde2e2c308a5e51c93f0c306e2df361d995358fe320e0fee3eafd88d0a7",
-        "path": "org/jetbrains/kotlin/kotlin-gradle-statistics-for-ide/2.3.20-ij253-105/kotlin-gradle-statistics-for-ide-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/kotlin-gradle-statistics-for-ide/2.3.0-dev-9992/kotlin-gradle-statistics-for-ide-2.3.0-dev-9992.jar",
+        "hash": "94ffb26541561992a8eb23937f28437782830f896b90a6eed6f97e479fffdfa0",
+        "path": "org/jetbrains/kotlin/kotlin-gradle-statistics-for-ide/2.3.0-dev-9992/kotlin-gradle-statistics-for-ide-2.3.0-dev-9992.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-jps-common-for-ide/2.3.20-ij253-105/kotlin-jps-common-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/kotlin-jps-common-for-ide/2.3.0-dev-9992/kotlin-jps-common-for-ide-2.3.0-dev-9992.jar",
         "hash": "4c42b6d0419bbdcb988df9ee3bd1d4f10fd90a3b1985966f66a9400d9c7a4ab0",
-        "path": "org/jetbrains/kotlin/kotlin-jps-common-for-ide/2.3.20-ij253-105/kotlin-jps-common-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/kotlin-jps-common-for-ide/2.3.0-dev-9992/kotlin-jps-common-for-ide-2.3.0-dev-9992.jar"
     },
     {
         "url": "org/jetbrains/kotlin/kotlin-jps-plugin-classpath/2.2.0/kotlin-jps-plugin-classpath-2.2.0.jar",
@@ -6595,9 +6360,9 @@
         "path": "org/jetbrains/kotlin/kotlin-jps-plugin-classpath/2.2.20/kotlin-jps-plugin-classpath-2.2.20.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-jps-plugin-classpath/2.3.20-ij253-105/kotlin-jps-plugin-classpath-2.3.20-ij253-105.jar",
-        "hash": "05d0e86d2a5bb97b0a3f10f49f101727a888fe5560096cbfcd6bad1cb7e7a2d3",
-        "path": "org/jetbrains/kotlin/kotlin-jps-plugin-classpath/2.3.20-ij253-105/kotlin-jps-plugin-classpath-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/kotlin-jps-plugin-classpath/2.3.0-dev-9992/kotlin-jps-plugin-classpath-2.3.0-dev-9992.jar",
+        "hash": "e8ce8e54bb4c5ecdfc61246ac2e804ce9190d5936fb4b94866f174807d098fb6",
+        "path": "org/jetbrains/kotlin/kotlin-jps-plugin-classpath/2.3.0-dev-9992/kotlin-jps-plugin-classpath-2.3.0-dev-9992.jar"
     },
     {
         "url": "org/jetbrains/kotlin/kotlin-jps-plugin-tests-for-ide/2.2.20/kotlin-jps-plugin-tests-for-ide-2.2.20.jar",
@@ -6624,6 +6389,11 @@
         "hash": "38135d3f995fc505d604aed2e82ac5ba858b2a6a3e476899c3b8be47fd222b68",
         "path": "org/jetbrains/kotlin/kotlin-project-model/1.6.0/kotlin-project-model-1.6.0.jar"
     },
+    {
+        "url": "org/jetbrains/kotlin/kotlin-reflect/1.6.10/kotlin-reflect-1.6.10.jar",
+        "hash": "3277ac102ae17aad10a55abec75ff5696c8d109790396434b496e75087854203",
+        "path": "org/jetbrains/kotlin/kotlin-reflect/1.6.10/kotlin-reflect-1.6.10.jar"
+    },
     {
         "url": "org/jetbrains/kotlin/kotlin-reflect/1.8.10/kotlin-reflect-1.8.10.jar",
         "hash": "99672410459045090d062a0194ed87008e2371f06946b6bfa7287c697f924bea",
@@ -6634,6 +6404,11 @@
         "hash": "a133e049f0a4e249651582428e166de4dfac9546adf436b6172119255ede510f",
         "path": "org/jetbrains/kotlin/kotlin-reflect/1.9.21/kotlin-reflect-1.9.21.jar"
     },
+    {
+        "url": "org/jetbrains/kotlin/kotlin-reflect/2.0.21/kotlin-reflect-2.0.21.jar",
+        "hash": "3ad2fcad0c09ddc0922debab4444d612144b7b465b75a8bb7587e20ddfafd799",
+        "path": "org/jetbrains/kotlin/kotlin-reflect/2.0.21/kotlin-reflect-2.0.21.jar"
+    },
     {
         "url": "org/jetbrains/kotlin/kotlin-reflect/2.2.20/kotlin-reflect-2.2.20.jar",
         "hash": "8209083a4a7c4e476d9842b078308fa96a96f07a6bd99f05f3586ee13289ab26",
@@ -6644,15 +6419,25 @@
         "hash": "9c111f8d08ade455566272d561921adc2b2cb6b7a4ccee38d9829c5e3a1ca6a3",
         "path": "org/jetbrains/kotlin/kotlin-script-runtime/2.0.21/kotlin-script-runtime-2.0.21.jar"
     },
+    {
+        "url": "org/jetbrains/kotlin/kotlin-script-runtime/2.0.21/kotlin-script-runtime-2.0.21.jar",
+        "hash": "9c111f8d08ade455566272d561921adc2b2cb6b7a4ccee38d9829c5e3a1ca6a3",
+        "path": "org/jetbrains/kotlin/kotlin-script-runtime/2.0.21/kotlin-script-runtime-2.0.21.jar"
+    },
+    {
+        "url": "org/jetbrains/kotlin/kotlin-script-runtime/2.0.21/kotlin-script-runtime-2.0.21.jar",
+        "hash": "9c111f8d08ade455566272d561921adc2b2cb6b7a4ccee38d9829c5e3a1ca6a3",
+        "path": "org/jetbrains/kotlin/kotlin-script-runtime/2.0.21/kotlin-script-runtime-2.0.21.jar"
+    },
     {
         "url": "org/jetbrains/kotlin/kotlin-script-runtime/2.2.20/kotlin-script-runtime-2.2.20.jar",
         "hash": "5c8bd5dd7ae1ea2eeb2778fdbeaa19a562184975f6cab8a0bb6779e4190731ae",
         "path": "org/jetbrains/kotlin/kotlin-script-runtime/2.2.20/kotlin-script-runtime-2.2.20.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-script-runtime/2.3.20-ij253-105/kotlin-script-runtime-2.3.20-ij253-105.jar",
-        "hash": "fa89d0587868efc8e58e4404fe13388c5ffd3a6af7621de2126f7fb1852abac1",
-        "path": "org/jetbrains/kotlin/kotlin-script-runtime/2.3.20-ij253-105/kotlin-script-runtime-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/kotlin-script-runtime/2.3.0-dev-9992/kotlin-script-runtime-2.3.0-dev-9992.jar",
+        "hash": "e9daa0322cdb4b3e9e9d576d383cba64a93f072e2282304d15f0a0db60c72bd6",
+        "path": "org/jetbrains/kotlin/kotlin-script-runtime/2.3.0-dev-9992/kotlin-script-runtime-2.3.0-dev-9992.jar"
     },
     {
         "url": "org/jetbrains/kotlin/kotlin-scripting-common/2.0.21/kotlin-scripting-common-2.0.21.jar",
@@ -6660,9 +6445,9 @@
         "path": "org/jetbrains/kotlin/kotlin-scripting-common/2.0.21/kotlin-scripting-common-2.0.21.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-scripting-common/2.3.20-ij253-105/kotlin-scripting-common-2.3.20-ij253-105.jar",
-        "hash": "32d24738025ee167848efaf649ddf71ffcbf6d7cdd6663c1c0b806e8a126cc5c",
-        "path": "org/jetbrains/kotlin/kotlin-scripting-common/2.3.20-ij253-105/kotlin-scripting-common-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/kotlin-scripting-common/2.3.0-dev-9992/kotlin-scripting-common-2.3.0-dev-9992.jar",
+        "hash": "30d13d43ab16d178908078c97565c1bb26279c7fc6ee35d4a183d87d26d1dad6",
+        "path": "org/jetbrains/kotlin/kotlin-scripting-common/2.3.0-dev-9992/kotlin-scripting-common-2.3.0-dev-9992.jar"
     },
     {
         "url": "org/jetbrains/kotlin/kotlin-scripting-compiler-embeddable/2.0.21/kotlin-scripting-compiler-embeddable-2.0.21.jar",
@@ -6675,14 +6460,14 @@
         "path": "org/jetbrains/kotlin/kotlin-scripting-compiler-impl-embeddable/2.0.21/kotlin-scripting-compiler-impl-embeddable-2.0.21.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-scripting-compiler-impl/2.3.20-ij253-105/kotlin-scripting-compiler-impl-2.3.20-ij253-105.jar",
-        "hash": "82a77f3df8d9b487e47c1a8611ae28ebcf64da2b1e879167d79edc99184950e9",
-        "path": "org/jetbrains/kotlin/kotlin-scripting-compiler-impl/2.3.20-ij253-105/kotlin-scripting-compiler-impl-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/kotlin-scripting-compiler-impl/2.3.0-dev-9992/kotlin-scripting-compiler-impl-2.3.0-dev-9992.jar",
+        "hash": "4c54faad020f03badbb652ca7505d177891497a8484db115a3ed64bd76b92b65",
+        "path": "org/jetbrains/kotlin/kotlin-scripting-compiler-impl/2.3.0-dev-9992/kotlin-scripting-compiler-impl-2.3.0-dev-9992.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-scripting-dependencies/2.3.20-ij253-105/kotlin-scripting-dependencies-2.3.20-ij253-105.jar",
-        "hash": "17a074363f443471816ed7aaf2220c0aa3506fb66cd5e5ea88b69fe93609a93c",
-        "path": "org/jetbrains/kotlin/kotlin-scripting-dependencies/2.3.20-ij253-105/kotlin-scripting-dependencies-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/kotlin-scripting-dependencies/2.3.0-dev-9992/kotlin-scripting-dependencies-2.3.0-dev-9992.jar",
+        "hash": "f5ef2b617341930b3e66e9652ebce7fd5e13569c75fdd55b08078974ff9ef1c1",
+        "path": "org/jetbrains/kotlin/kotlin-scripting-dependencies/2.3.0-dev-9992/kotlin-scripting-dependencies-2.3.0-dev-9992.jar"
     },
     {
         "url": "org/jetbrains/kotlin/kotlin-scripting-jvm/2.0.21/kotlin-scripting-jvm-2.0.21.jar",
@@ -6690,9 +6475,9 @@
         "path": "org/jetbrains/kotlin/kotlin-scripting-jvm/2.0.21/kotlin-scripting-jvm-2.0.21.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-scripting-jvm/2.3.20-ij253-105/kotlin-scripting-jvm-2.3.20-ij253-105.jar",
-        "hash": "fcefe72ece37dcd425701c4731bd1a5e8bc63322563898b1229b98fb4f2a4997",
-        "path": "org/jetbrains/kotlin/kotlin-scripting-jvm/2.3.20-ij253-105/kotlin-scripting-jvm-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/kotlin-scripting-jvm/2.3.0-dev-9992/kotlin-scripting-jvm-2.3.0-dev-9992.jar",
+        "hash": "754d0218d40d74d0f6bf92e0577c8aa443266f9d84b9347e6940fbff6500ddd9",
+        "path": "org/jetbrains/kotlin/kotlin-scripting-jvm/2.3.0-dev-9992/kotlin-scripting-jvm-2.3.0-dev-9992.jar"
     },
     {
         "url": "org/jetbrains/kotlin/kotlin-stdlib-common/1.7.20/kotlin-stdlib-common-1.7.20.jar",
@@ -6709,6 +6494,11 @@
         "hash": "1da0d306c995945e1f807240ef64b5cd2dd5ac58612afb1a8596143d10b7ded5",
         "path": "org/jetbrains/kotlin/kotlin-stdlib-jdk8/1.7.20/kotlin-stdlib-jdk8-1.7.20.jar"
     },
+    {
+        "url": "org/jetbrains/kotlin/kotlin-stdlib/2.0.21/kotlin-stdlib-2.0.21.jar",
+        "hash": "f31cc53f105a7e48c093683bbd5437561d1233920513774b470805641bedbc09",
+        "path": "org/jetbrains/kotlin/kotlin-stdlib/2.0.21/kotlin-stdlib-2.0.21.jar"
+    },
     {
         "url": "org/jetbrains/kotlin/kotlin-stdlib/2.2.20/kotlin-stdlib-2.2.20.jar",
         "hash": "8836ccffd3585fadda9901244b20d42901d2f3cd581058d8434e2ffabcf3a3e7",
@@ -6730,44 +6520,44 @@
         "path": "org/jetbrains/kotlin/kotlin-tooling-core/1.9.20-dev-8162/kotlin-tooling-core-1.9.20-dev-8162.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlinx-serialization-compiler-plugin-for-ide/2.3.20-ij253-105/kotlinx-serialization-compiler-plugin-for-ide-2.3.20-ij253-105.jar",
-        "hash": "7810d0e3a97b3722d380c5a95e13936b3320acabd1123b80214bde25ea21345b",
-        "path": "org/jetbrains/kotlin/kotlinx-serialization-compiler-plugin-for-ide/2.3.20-ij253-105/kotlinx-serialization-compiler-plugin-for-ide-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/kotlinx-serialization-compiler-plugin-for-ide/2.3.0-dev-9992/kotlinx-serialization-compiler-plugin-for-ide-2.3.0-dev-9992.jar",
+        "hash": "7566ed7641a9eb3852d51a58f15f0815827c903b493ed0b7386a9ee4f83769ba",
+        "path": "org/jetbrains/kotlin/kotlinx-serialization-compiler-plugin-for-ide/2.3.0-dev-9992/kotlinx-serialization-compiler-plugin-for-ide-2.3.0-dev-9992.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/lombok-compiler-plugin-for-ide/2.3.20-ij253-105/lombok-compiler-plugin-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/lombok-compiler-plugin-for-ide/2.3.0-dev-9992/lombok-compiler-plugin-for-ide-2.3.0-dev-9992.jar",
         "hash": "8bc0ca5c9bb47b4ae74ab75306e8c0481d2748b3165dc850165d72d199540653",
-        "path": "org/jetbrains/kotlin/lombok-compiler-plugin-for-ide/2.3.20-ij253-105/lombok-compiler-plugin-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/lombok-compiler-plugin-for-ide/2.3.0-dev-9992/lombok-compiler-plugin-for-ide-2.3.0-dev-9992.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/low-level-api-fir-for-ide/2.3.20-ij253-105/low-level-api-fir-for-ide-2.3.20-ij253-105.jar",
-        "hash": "7630bf98643864a6f420375e1c49fbd851b9a284e6e691f1e60fb55a21426898",
-        "path": "org/jetbrains/kotlin/low-level-api-fir-for-ide/2.3.20-ij253-105/low-level-api-fir-for-ide-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/low-level-api-fir-for-ide/2.3.0-dev-9992/low-level-api-fir-for-ide-2.3.0-dev-9992.jar",
+        "hash": "ec20ff6913fc4e02d83ca972f7be35046890f27a1ba3b4461acc6a4031c02566",
+        "path": "org/jetbrains/kotlin/low-level-api-fir-for-ide/2.3.0-dev-9992/low-level-api-fir-for-ide-2.3.0-dev-9992.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/noarg-compiler-plugin-for-ide/2.3.20-ij253-105/noarg-compiler-plugin-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/noarg-compiler-plugin-for-ide/2.3.0-dev-9992/noarg-compiler-plugin-for-ide-2.3.0-dev-9992.jar",
         "hash": "261a90d908355e185f0a291aa71b3ce1f4e3c67aa31411244ef8c124958b0c77",
-        "path": "org/jetbrains/kotlin/noarg-compiler-plugin-for-ide/2.3.20-ij253-105/noarg-compiler-plugin-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/noarg-compiler-plugin-for-ide/2.3.0-dev-9992/noarg-compiler-plugin-for-ide-2.3.0-dev-9992.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/parcelize-compiler-plugin-for-ide/2.3.20-ij253-105/parcelize-compiler-plugin-for-ide-2.3.20-ij253-105.jar",
-        "hash": "5aeded4499d6d8a99b5392944a93b8948b7721d7f13ddefd6046b22294f08408",
-        "path": "org/jetbrains/kotlin/parcelize-compiler-plugin-for-ide/2.3.20-ij253-105/parcelize-compiler-plugin-for-ide-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/parcelize-compiler-plugin-for-ide/2.3.0-dev-9992/parcelize-compiler-plugin-for-ide-2.3.0-dev-9992.jar",
+        "hash": "c4e51a757d46f19bdc2264c7be0cba0cc52eb52c9047c0be9b1df91eb8195f4e",
+        "path": "org/jetbrains/kotlin/parcelize-compiler-plugin-for-ide/2.3.0-dev-9992/parcelize-compiler-plugin-for-ide-2.3.0-dev-9992.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/sam-with-receiver-compiler-plugin-for-ide/2.3.20-ij253-105/sam-with-receiver-compiler-plugin-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/sam-with-receiver-compiler-plugin-for-ide/2.3.0-dev-9992/sam-with-receiver-compiler-plugin-for-ide-2.3.0-dev-9992.jar",
         "hash": "98457d26126f1095049a8769d78168ff7d0907f0b472ee28967073709b4b4607",
-        "path": "org/jetbrains/kotlin/sam-with-receiver-compiler-plugin-for-ide/2.3.20-ij253-105/sam-with-receiver-compiler-plugin-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/sam-with-receiver-compiler-plugin-for-ide/2.3.0-dev-9992/sam-with-receiver-compiler-plugin-for-ide-2.3.0-dev-9992.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/scripting-compiler-plugin-for-ide/2.3.20-ij253-105/scripting-compiler-plugin-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/scripting-compiler-plugin-for-ide/2.3.0-dev-9992/scripting-compiler-plugin-for-ide-2.3.0-dev-9992.jar",
         "hash": "75048ae78a873e992533ba3c376a65701cff28fbcafd79d587efc999a638e0bd",
-        "path": "org/jetbrains/kotlin/scripting-compiler-plugin-for-ide/2.3.20-ij253-105/scripting-compiler-plugin-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/scripting-compiler-plugin-for-ide/2.3.0-dev-9992/scripting-compiler-plugin-for-ide-2.3.0-dev-9992.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/symbol-light-classes-for-ide/2.3.20-ij253-105/symbol-light-classes-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/symbol-light-classes-for-ide/2.3.0-dev-9992/symbol-light-classes-for-ide-2.3.0-dev-9992.jar",
         "hash": "298e61756dab332adc36712f14803e47f65f114f736c41cace04eaef2cce380e",
-        "path": "org/jetbrains/kotlin/symbol-light-classes-for-ide/2.3.20-ij253-105/symbol-light-classes-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/symbol-light-classes-for-ide/2.3.0-dev-9992/symbol-light-classes-for-ide-2.3.0-dev-9992.jar"
     },
     {
         "url": "org/jetbrains/kotlinx/atomicfu-jvm/0.20.2/atomicfu-jvm-0.20.2.jar",
@@ -6789,6 +6579,16 @@
         "hash": "d767014ad0c9a27d27d26fd38e7afa030aee0d141338f108781ff02ecf2fdab5",
         "path": "org/jetbrains/kotlinx/kotlinx-collections-immutable-jvm/0.4.0/kotlinx-collections-immutable-jvm-0.4.0.jar"
     },
+    {
+        "url": "org/jetbrains/kotlinx/kotlinx-coroutines-core-jvm/1.6.4/kotlinx-coroutines-core-jvm-1.6.4.jar",
+        "hash": "c24c8bb27bb320c4a93871501a7e5e0c61607638907b197aef675513d4c820be",
+        "path": "org/jetbrains/kotlinx/kotlinx-coroutines-core-jvm/1.6.4/kotlinx-coroutines-core-jvm-1.6.4.jar"
+    },
+    {
+        "url": "org/jetbrains/kotlinx/kotlinx-coroutines-core-jvm/1.6.4/kotlinx-coroutines-core-jvm-1.6.4.jar",
+        "hash": "c24c8bb27bb320c4a93871501a7e5e0c61607638907b197aef675513d4c820be",
+        "path": "org/jetbrains/kotlinx/kotlinx-coroutines-core-jvm/1.6.4/kotlinx-coroutines-core-jvm-1.6.4.jar"
+    },
     {
         "url": "org/jetbrains/kotlinx/kotlinx-datetime-jvm/0.6.2/kotlinx-datetime-jvm-0.6.2.jar",
         "hash": "102764921129e1e44a74f408b7a0b8dac6d1892c6042e0e48f8bdbbbf78c6d2e",
@@ -6910,14 +6710,29 @@
         "path": "org/jetbrains/runtime/jbr-api/1.9.0/jbr-api-1.9.0.jar"
     },
     {
-        "url": "org/jetbrains/skiko/skiko-awt-runtime-all/0.9.37.3/skiko-awt-runtime-all-0.9.37.3.jar",
-        "hash": "920a8209561ed5dcf362b227bdb337c358402dc8914a08e507bdbbdbbd3bbe06",
-        "path": "org/jetbrains/skiko/skiko-awt-runtime-all/0.9.37.3/skiko-awt-runtime-all-0.9.37.3.jar"
+        "url": "org/jetbrains/skiko/skiko-awt-runtime-all/0.8.18/skiko-awt-runtime-all-0.8.18.jar",
+        "hash": "3b50eeef280bf673bcd02cbb2ea9d3e43d88f87f2d51409cc84d99453896629c",
+        "path": "org/jetbrains/skiko/skiko-awt-runtime-all/0.8.18/skiko-awt-runtime-all-0.8.18.jar"
+    },
+    {
+        "url": "org/jetbrains/skiko/skiko-awt-runtime-all/0.9.24/skiko-awt-runtime-all-0.9.24.jar",
+        "hash": "7c6b8c7f5584da96c1cfd28dd929905b40e265d4debb820bb51177543f5eb9bf",
+        "path": "org/jetbrains/skiko/skiko-awt-runtime-all/0.9.24/skiko-awt-runtime-all-0.9.24.jar"
+    },
+    {
+        "url": "org/jetbrains/skiko/skiko-awt/0.8.18/skiko-awt-0.8.18.jar",
+        "hash": "637f5de1a208f1368ac51b5a286a4827cec828cd62dda332dc3400b8543e243d",
+        "path": "org/jetbrains/skiko/skiko-awt/0.8.18/skiko-awt-0.8.18.jar"
+    },
+    {
+        "url": "org/jetbrains/skiko/skiko-awt/0.8.18/skiko-awt-0.8.18.jar",
+        "hash": "637f5de1a208f1368ac51b5a286a4827cec828cd62dda332dc3400b8543e243d",
+        "path": "org/jetbrains/skiko/skiko-awt/0.8.18/skiko-awt-0.8.18.jar"
     },
     {
-        "url": "org/jetbrains/skiko/skiko-awt/0.9.37.3/skiko-awt-0.9.37.3.jar",
-        "hash": "cdfe998711c8f0fa84f21745ebcfe6d840d307c4ceea7f0dda3158be2bb2193d",
-        "path": "org/jetbrains/skiko/skiko-awt/0.9.37.3/skiko-awt-0.9.37.3.jar"
+        "url": "org/jetbrains/skiko/skiko-awt/0.9.24/skiko-awt-0.9.24.jar",
+        "hash": "273d20f61fe075ba434b220c5f38a58afe2b9f1e0c72d296b7bac2344d499761",
+        "path": "org/jetbrains/skiko/skiko-awt/0.9.24/skiko-awt-0.9.24.jar"
     },
     {
         "url": "org/jetbrains/skiko/skiko-awt/0.9.4/skiko-awt-0.9.4.jar",
@@ -7064,11 +6879,6 @@
         "hash": "e89df61466f0807f8a86db0e8805a837e59462c8ca47c67786e432133c490aca",
         "path": "org/json/json/20240205/json-20240205.jar"
     },
-    {
-        "url": "org/json/json/20240303/json-20240303.jar",
-        "hash": "3cf6cd6892e32e2b4c1c39e0f52f5248a2f5b37646fdfbb79a66b46b618414ed",
-        "path": "org/json/json/20240303/json-20240303.jar"
-    },
     {
         "url": "org/jsoup/jsoup/1.21.2/jsoup-1.21.2.jar",
         "hash": "f05496e255734759f0d4b5632da7b24f81313147c78c69e90ad045d096191344",
@@ -7194,11 +7004,6 @@
         "hash": "fe8da88bb31b6372855741fbd81ee1c7477b4f8a0624d3dafd20ee23e184650e",
         "path": "org/languagetool/portuguese-pos-dict/1.2.0/portuguese-pos-dict-1.2.0.jar"
     },
-    {
-        "url": "org/latencyutils/LatencyUtils/2.0.3/LatencyUtils-2.0.3.jar",
-        "hash": "a32a9ffa06b2f4e01c5360f8f9df7bc5d9454a5d373cd8f361347fa5a57165ec",
-        "path": "org/latencyutils/LatencyUtils/2.0.3/LatencyUtils-2.0.3.jar"
-    },
     {
         "url": "org/lwjgl/lwjgl-tinyfd/3.3.1/lwjgl-tinyfd-3.3.1.jar",
         "hash": "488f51ed95f0fac48d1d87cb0e3bac08c012dcbf6ef3c1688685d708cdbccd56",
@@ -7419,11 +7224,6 @@
         "hash": "e7c2a48e8515ba1f49fa637d57b4e2f590b3f5bd97407ac699c3aa5efb1204a9",
         "path": "org/slf4j/slf4j-api/2.0.13/slf4j-api-2.0.13.jar"
     },
-    {
-        "url": "org/slf4j/slf4j-api/2.0.16/slf4j-api-2.0.16.jar",
-        "hash": "a12578dde1ba00bd9b816d388a0b879928d00bab3c83c240f7013bf4196c579a",
-        "path": "org/slf4j/slf4j-api/2.0.16/slf4j-api-2.0.16.jar"
-    },
     {
         "url": "org/slf4j/slf4j-api/2.0.17/slf4j-api-2.0.17.jar",
         "hash": "7b751d952061954d5abfed7181c1f645d336091b679891591d63329c622eb832",
@@ -7669,16 +7469,6 @@
         "hash": "7cbaa6f42e2c8412ef13cd0fb7f81936d64a1c3ea7c4f69cf75bb4e9410cb76b",
         "path": "tech/units/indriya/1.3/indriya-1.3.jar"
     },
-    {
-        "url": "tech/units/indriya/1.3/indriya-1.3.jar",
-        "hash": "7cbaa6f42e2c8412ef13cd0fb7f81936d64a1c3ea7c4f69cf75bb4e9410cb76b",
-        "path": "tech/units/indriya/1.3/indriya-1.3.jar"
-    },
-    {
-        "url": "tech/uom/lib/uom-lib-common/1.1/uom-lib-common-1.1.jar",
-        "hash": "4add5fbcb7f548b79230ed7e01cb9fd4f9e2524bd1598dbcbfd8150563fe27f7",
-        "path": "tech/uom/lib/uom-lib-common/1.1/uom-lib-common-1.1.jar"
-    },
     {
         "url": "tech/uom/lib/uom-lib-common/1.1/uom-lib-common-1.1.jar",
         "hash": "4add5fbcb7f548b79230ed7e01cb9fd4f9e2524bd1598dbcbfd8150563fe27f7",
@@ -7694,11 +7484,6 @@
         "hash": "453886930ba7ba0d80d1158577e3e10d814e2c739ee17e297f062542d92dfd04",
         "path": "ua/net/nlp/morfologik-ukrainian-lt/6.7.1/morfologik-ukrainian-lt-6.7.1.jar"
     },
-    {
-        "url": "ua/net/nlp/morfologik-ukrainian-lt/6.7.1/morfologik-ukrainian-lt-6.7.1.jar",
-        "hash": "453886930ba7ba0d80d1158577e3e10d814e2c739ee17e297f062542d92dfd04",
-        "path": "ua/net/nlp/morfologik-ukrainian-lt/6.7.1/morfologik-ukrainian-lt-6.7.1.jar"
-    },
     {
         "url": "uk/org/webcompere/system-stubs-core/2.1.8/system-stubs-core-2.1.8.jar",
         "hash": "9c27322cfc7043c75384ad444007b0880ca18fe7231d69bfa69616bc773cafe1",
