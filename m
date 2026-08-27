From: "Stzx" <silence.m@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maple-mono: 7.9 -> 8.0
Date: Thu, 27 Aug 2026 15:21:00 +0000
Message-ID: <557085.patch.4221fc60f3e7@nixpkgs.nixlore.dev>
In-Reply-To: <557085@nixpkgs.nixlore.dev>
References: <557085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557085/commits/4221fc60f3e7e47fbb4e360e1defc1f155615663
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/maple-font/default.nix | 157 ++++++++++++------
 pkgs/data/fonts/maple-font/hashes.json | 220 ++++++++++++++++++++-----
 pkgs/data/fonts/maple-font/update.py   |  16 +-
 3 files changed, 286 insertions(+), 107 deletions(-)

diff --git a/pkgs/data/fonts/maple-font/default.nix b/pkgs/data/fonts/maple-font/default.nix
index 03b9366974b8..2c97740158b9 100644
--- a/pkgs/data/fonts/maple-font/default.nix
+++ b/pkgs/data/fonts/maple-font/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   unzip,
   fetchurl,
 }:
@@ -15,9 +15,9 @@ let
       hash,
       desc,
     }:
-    stdenv.mkDerivation rec {
+    stdenvNoCC.mkDerivation rec {
       inherit pname;
-      version = "7.9";
+      version = "8.0-beta.2";
       src = fetchurl {
         url = "https://github.com/subframe7536/Maple-font/releases/download/v${version}/${pname}.zip";
         inherit hash;
@@ -44,20 +44,27 @@ let
       };
     };
 
+  # *Variants rules from `release-manifest.json`
+
   typeVariants = {
     truetype = {
       suffix = "TTF";
-      desc = "monospace TrueType";
+      desc = "TrueType";
     };
 
     truetype-autohint = {
       suffix = "TTF-AutoHint";
-      desc = "monospace ttf autohint";
+      desc = "TrueType AutoHint";
+    };
+
+    opentype = {
+      suffix = "OTF";
+      desc = "OpenType";
     };
 
     variable = {
-      suffix = "Variable";
-      desc = "monospace variable";
+      suffix = "VF";
+      desc = "variable";
     };
 
     woff2 = {
@@ -65,11 +72,6 @@ let
       desc = "WOFF2.0";
     };
 
-    opentype = {
-      suffix = "OTF";
-      desc = "OpenType";
-    };
-
     NF = {
       suffix = "NF";
       desc = "Nerd Font";
@@ -80,28 +82,38 @@ let
       desc = "Nerd Font unhinted";
     };
 
-    CN = {
-      suffix = "CN";
-      desc = "monospace CN";
+    NF-VF = {
+      suffix = "NF-VF";
+      desc = "Nerd Font variable";
     };
 
-    CN-unhinted = {
-      suffix = "CN-unhinted";
-      desc = "monospace CN unhinted";
+    NFMono-unhinted = {
+      suffix = "NFMono-unhinted";
+      desc = "Nerd Font Mono(icons occupy one Latin-character width) unhinted";
     };
 
-    NF-CN = {
-      suffix = "NF-CN";
-      desc = "Nerd Font CN";
+    NFPropo-unhinted = {
+      suffix = "NFPropo-unhinted";
+      desc = "Nerd Font Propo(variable-width icons) unhinted";
     };
+  };
 
-    NF-CN-unhinted = {
-      suffix = "NF-CN-unhinted";
-      desc = "Nerd Font CN unhinted";
+  widthVariants = {
+    default = {
+      suffix = "";
+      desc = "Default width";
+    };
+    SL = {
+      suffix = "SL";
+      desc = "Slim width";
     };
   };
 
   ligatureVariants = {
+    Ligature = {
+      suffix = "";
+      desc = "Default Ligature";
+    };
     No-Ligature = {
       suffix = "NL";
       desc = "No Ligature";
@@ -116,33 +128,78 @@ let
     };
   };
 
-  combinedFonts =
-    lib.concatMapAttrs (
-      ligName: ligVariant:
-      lib.concatMapAttrs (
-        typeName: typeVariant:
+  cjkVariants = {
+    CN = {
+      suffix = "CN";
+      desc = "Simplified Chinese, with common Traditional Chinese and Japanese ranges";
+    };
+    TC = {
+      suffix = "TC";
+      desc = "Traditional Chinese";
+    };
+    JP = {
+      suffix = "JP";
+      desc = "Japanese";
+    };
+    KR = {
+      suffix = "KR";
+      desc = "Korean";
+    };
+  };
+
+  cjkTypeVariants = {
+    default = {
+      suffix = "";
+      desc = "";
+    };
+    unhinted = {
+      suffix = "-unhinted";
+      desc = "unhinted";
+    };
+    VF = {
+      suffix = "-VF";
+      desc = "variable";
+    };
+  };
+
+  toVariantList = variants: lib.mapAttrsToList (_: v: { inherit (v) suffix desc; }) variants;
+
+  baseSuffix = combo: with combo; "${lig.suffix}${width.suffix}-${type.suffix}";
+  baseDesc = combo: with combo; "${lig.desc} ${width.desc} ${type.desc}";
+  baseCombos = lib.cartesianProduct {
+    lig = toVariantList ligatureVariants;
+    width = toVariantList widthVariants;
+    type = toVariantList typeVariants;
+  };
+
+  cjkSuffix = combo: with combo; "${lig.suffix}${width.suffix}-NF-${lang.suffix}${type.suffix}";
+  cjkDesc = combo: with combo; "${lig.desc} ${width.desc} ${lang.desc} ${type.desc}";
+  cjkCombos = lib.cartesianProduct {
+    lig = toVariantList ligatureVariants;
+    width = toVariantList widthVariants;
+    lang = toVariantList cjkVariants;
+    type = toVariantList cjkTypeVariants;
+  };
+
+  mkPkgs =
+    combos: getSuffix: getDesc:
+    builtins.listToAttrs (
+      map (
+        combo:
         let
-          pname = "MapleMono${ligVariant.suffix}-${typeVariant.suffix}";
+          suffix = getSuffix combo;
+
+          pname = "MapleMono${suffix}";
         in
-        {
-          "${ligVariant.suffix}-${typeVariant.suffix}" = maple-font {
-            inherit pname;
-            desc = "${ligVariant.desc} ${typeVariant.desc}";
-            hash = hashes.${pname};
-          };
-        }
-      ) typeVariants
-    ) ligatureVariants
-    // lib.mapAttrs (
-      _: value:
-      let
-        pname = "MapleMono-${value.suffix}";
-      in
-      maple-font {
-        inherit pname;
-        inherit (value) desc;
-        hash = hashes.${pname};
-      }
-    ) typeVariants;
+        lib.nameValuePair "${lib.removePrefix "-" suffix}" (maple-font {
+          inherit pname;
+          desc = getDesc combo;
+          hash = hashes.${pname};
+        })
+      ) combos
+    );
+
+  combinedFonts = (mkPkgs baseCombos baseSuffix baseDesc) // (mkPkgs cjkCombos cjkSuffix cjkDesc);
+
 in
 combinedFonts
diff --git a/pkgs/data/fonts/maple-font/hashes.json b/pkgs/data/fonts/maple-font/hashes.json
index 7346d8bef1a0..1f59c408f8d1 100644
--- a/pkgs/data/fonts/maple-font/hashes.json
+++ b/pkgs/data/fonts/maple-font/hashes.json
@@ -1,46 +1,178 @@
 {
-  "MapleMono-CN-unhinted": "sha256-1By3JyHpnP5PvRp7DxgqATRX3kaqYSAY+STdAkaZ07k=",
-  "MapleMono-CN": "sha256-yx55ssI9/3cq41F4TvK4RFSmGzkg6bIL1dtL8gfkRy0=",
-  "MapleMono-NF-CN-unhinted": "sha256-q4hSKTLPQBXf/q723txZoipf7+zcxuWD2fzZl9pbfKw=",
-  "MapleMono-NF-CN": "sha256-r5E7YyKQU0iz9Q5Dl/7cNbOogNte/8znlpADBR3NPpQ=",
-  "MapleMono-NF-unhinted": "sha256-gkjWJgZgvhBmtevpDSUTFYLfg4PzjbHChN0fLcnStG4=",
-  "MapleMono-NF": "sha256-WQmLh8iV2HFjXTdoDogACuKysltVQoGVsijsWJ41+4k=",
-  "MapleMono-OTF": "sha256-7PR7hRrkABsAVkOZURr43JYVM5066d7VToVH1tGtPaE=",
-  "MapleMono-TTF-AutoHint": "sha256-yDtFoH3Nzqy9SZhqhitW9g8xyLl2VG+uoaPyuj26QDU=",
-  "MapleMono-TTF": "sha256-OjX48Gab7z3e2d8gjMRSam91cyEOE0gW6QhKiYEnHXU=",
-  "MapleMono-Variable": "sha256-ueV2d8xOwGnOF4vZZdZs0UvSbBLjfYnXhv+Vkzm/jJM=",
-  "MapleMono-Woff2": "sha256-XjjoOwB+cVfCU8P1fApvgEFTePSFnUPrPPSx2FgAFoE=",
-  "MapleMonoNL-CN-unhinted": "sha256-gL9tuJILKZnZAOCPnlAx92hrrrctvbgIkfLBrpzsYG8=",
-  "MapleMonoNL-CN": "sha256-/Vpcmg3MBLNWta2pe5Imac7AnUfzLHiGq+PLLam0NkM=",
-  "MapleMonoNL-NF-CN-unhinted": "sha256-bTCsaUJyaltTEXyC5rN4FErAKmKo5rKHArlh24Y5Csk=",
-  "MapleMonoNL-NF-CN": "sha256-YQPTpz0Ald5rNOcJ8+yvEUfjWrdxfAMGjgfAuwqO+i4=",
-  "MapleMonoNL-NF-unhinted": "sha256-a3HytphxXBmdYH+nKbvEcqKYwQcvW1xRX3ykBX/OYAk=",
-  "MapleMonoNL-NF": "sha256-9rLG0ZgcozhylEnboMrwe6BXUe3R1LR0tG17MWs8DbM=",
-  "MapleMonoNL-OTF": "sha256-BZ4gVgTqrvxm8ECuwY9w7WLawY5Fq01g4DhHIUZD7wU=",
-  "MapleMonoNL-TTF-AutoHint": "sha256-rY2oGaoCVK84agd+OaNHZXqoxu/1WF4mEx9jcyGiq38=",
-  "MapleMonoNL-TTF": "sha256-L39wKhIc2RB1GEnd529DHYGlvhYYUH9XJGBtMUcCi4g=",
-  "MapleMonoNL-Variable": "sha256-v8LYpGBQ6Nc9p8CaWbrawexuvSz/Z4NUj5AFzlQluE8=",
-  "MapleMonoNL-Woff2": "sha256-7mjuolU/srX/+6abV+y15bpd1hMnhUhckA4+aA7X0iE=",
-  "MapleMonoNormal-CN-unhinted": "sha256-Sw23bRf9ED1lSGIoegf4O3xUeZFyixRRIq2kIB/Zqo0=",
-  "MapleMonoNormal-CN": "sha256-DulVez9MlFZLZnpF7p+yKBj4gNh78XBofHs9AVHFhMs=",
-  "MapleMonoNormal-NF-CN-unhinted": "sha256-pP+Bq2LsS+uwp+vNA1KJ/txVGKTy9j3JeBQfZ9GfGBw=",
-  "MapleMonoNormal-NF-CN": "sha256-JK6xTtdW14sRLmaS6gLGaeFq+qDwHnv9uzfS5j+kX6c=",
-  "MapleMonoNormal-NF-unhinted": "sha256-bjAfckcoVuGy8vkdJSKka0G2rgwUyY7IIDLb/B2CC8k=",
-  "MapleMonoNormal-NF": "sha256-3xwaXueEwooa0iiuEzXTu4I5rEg9udt/O6mGEE4Gl3I=",
-  "MapleMonoNormal-OTF": "sha256-aVSCsamEDYfh+yU2e7R4zcULFWYQX7q1QC1KoA87sPo=",
-  "MapleMonoNormal-TTF-AutoHint": "sha256-1MeM5hxkmVoM58MGY14xsCfveFETEJrL2amWf5yHeyI=",
-  "MapleMonoNormal-TTF": "sha256-OUuyK1d+L+PQmHeNSxe77ly7c833FTYyULuEe9cbh38=",
-  "MapleMonoNormal-Variable": "sha256-1ud9zOHF1oY2OS/U13pCLnRgLDH0Zd5j1eIiMB/F9jc=",
-  "MapleMonoNormal-Woff2": "sha256-MZcyS34l1rw+d9wNWXjxmm1kmjsvTLgwisPGDLkR5Dw=",
-  "MapleMonoNormalNL-CN-unhinted": "sha256-pUPwGnmNaz8DZ7EiEBuc77FpCgB+mA3ueZXl0I5ynUU=",
-  "MapleMonoNormalNL-CN": "sha256-IOMfTCGI4tqFGQSKkrPMBBPrAuO7lgxflKx8Za0Kni0=",
-  "MapleMonoNormalNL-NF-CN-unhinted": "sha256-G9a0vjBi5u8rSqpE4ETQXvpFAa/TxCNnhCFUvbA2fQs=",
-  "MapleMonoNormalNL-NF-CN": "sha256-r4CCxITLEQPabC76S3b0A/40L5o6yB/2ZbjGxmwviGM=",
-  "MapleMonoNormalNL-NF-unhinted": "sha256-30H37xTIqrjHNhjzyEcffdlO+ysbAolCPVTjJG3QIus=",
-  "MapleMonoNormalNL-NF": "sha256-OmZHjJaa0334tHz2fAZPxNQ6/a03bMcbScCdGMDXGeQ=",
-  "MapleMonoNormalNL-OTF": "sha256-WdtNGfp/kUZIUjsEovVc4TXALObDFibSN/thhDlcLfU=",
-  "MapleMonoNormalNL-TTF-AutoHint": "sha256-mxh+2EXBoaZWKywmSRSiRaMUU53Z67MJwjilZUnJ6As=",
-  "MapleMonoNormalNL-TTF": "sha256-XbJKKE0tBOUnp3WkfUGBaesdEWWBj/VGWVNLwGt9Yec=",
-  "MapleMonoNormalNL-Variable": "sha256-+nQjxTd6WH0gCCCUMa4Wr6pJzufddcpwxsf4YyykhLk=",
-  "MapleMonoNormalNL-Woff2": "sha256-b9bIZoZX1LVfEIoRXln6eggXV/KfWZ6/wwqFWLhXJb8="
+  "MapleMono-NF-CN-unhinted": "sha256-GTNbViqcP5QJiGec0BtY9DfTf0RQaZ/cdzUBK1x5m7A=",
+  "MapleMono-NF-CN-VF": "sha256-AY3Oavyym9eCPz27BD3V5dx8BjsmsHIgDjzmqaL+eMo=",
+  "MapleMono-NF-CN": "sha256-7J9LdxJfme02eKNs5+Z2uoS4nI1brh0jqrguzIDo+qQ=",
+  "MapleMono-NF-JP-unhinted": "sha256-1xi/LCoUgzi9zCJ0jBW7n1ubrdmPuUdhFKBe2paC0do=",
+  "MapleMono-NF-JP-VF": "sha256-o+P3PSY60kqsYZLZ6LTnRd6LisDJvcz148bIrpagZEA=",
+  "MapleMono-NF-JP": "sha256-jojFOHYD8IZeu+xvHDKULqo6/qNChsl213i20DDl7WI=",
+  "MapleMono-NF-KR-unhinted": "sha256-niZvmZsHa3NGnxw3O3kJO806ObiqNyub53pTHDP5Cvw=",
+  "MapleMono-NF-KR-VF": "sha256-D5xVBImqZDfWCSDj3Em89rfwDsmtsvhusJaBvau+5v0=",
+  "MapleMono-NF-KR": "sha256-gsas3p9pPg3ocruYa1aFJ8Hv37rjQo3ywr94ZrpwZ0k=",
+  "MapleMono-NF-TC-unhinted": "sha256-xWs17/1pByF7MY5xvMLQHs1pmCSHo+rO8HziBStTzaI=",
+  "MapleMono-NF-TC-VF": "sha256-3NUF2P6SX3OnhQlA66mC/agvRBh/aeSUk6LBhVdXVcU=",
+  "MapleMono-NF-TC": "sha256-RPrGj7cFvA/CT4aBoH97kmEL6f7IhvubxF4bNt+segc=",
+  "MapleMono-NF-unhinted": "sha256-a8zYxa+7+uWSuW94IIHBnxXteMI+2f9sxHl8Biar0KM=",
+  "MapleMono-NF-VF": "sha256-Bvw6liR+HnC5OPF+hdjzz/fQDv2pxufJWQi/eHU/rl4=",
+  "MapleMono-NF": "sha256-CPZgr/ztQ4g9lij6w5/GV2hgxUO42TICUxBkfxFBASU=",
+  "MapleMono-NFMono-unhinted": "sha256-0dT066qN2a/r/CjZDjRqbYMTvTmkHo5Nrkc9wszcn/Y=",
+  "MapleMono-NFPropo-unhinted": "sha256-rl0rtV5qvogoOyHOdohWDsbv7BLRtRz+0gf4D1Os22Y=",
+  "MapleMono-OTF": "sha256-T2Rr6AThMT1NJYebQlUUwi8rdPQV4DeDkN1WuZ2ZcxQ=",
+  "MapleMono-TTF-AutoHint": "sha256-Ou+esr53xKs2u94Y6PV/taQ8AVqguBE9EYJ6bg68BHU=",
+  "MapleMono-TTF": "sha256-6dHtZ3m2gLSbHCFx2wOHZpeZv8guRHhH+Q62dRIBVg0=",
+  "MapleMono-VF": "sha256-ivFpKXKT0U0Ccx8cPMtzreyO6Ir7v+ZS9DnyuglHnKo=",
+  "MapleMono-Woff2": "sha256-2BzdIQv5s1nNWA2hnbc7EP/xIlfxj6MRwf5UH9MM/HE=",
+  "MapleMonoNL-NF-CN-unhinted": "sha256-3tFBzw7ZgiEouiMSKq8hLotMPdEHAKtVAi5yyoKtEcc=",
+  "MapleMonoNL-NF-CN-VF": "sha256-cXLteLfa0nvGZSz/ec01IgJD08KUCa6mio7+Ohm+KYo=",
+  "MapleMonoNL-NF-CN": "sha256-/1HGssN2FrujD/42HncnRxxav+FJhNfClyvCFGCwfvE=",
+  "MapleMonoNL-NF-JP-unhinted": "sha256-ZoWnWPv23HCt5t0wjjf2ivuBExcHoEvbVrHDEvU0UqQ=",
+  "MapleMonoNL-NF-JP-VF": "sha256-BMG7oNeaGvP/yF53qfZZFdJG8BZ4orR0AEqris6kCSA=",
+  "MapleMonoNL-NF-JP": "sha256-Swgbv/+M4NrouNpB3gzc8KjbFysKC2YDz3HTSEBifT0=",
+  "MapleMonoNL-NF-KR-unhinted": "sha256-MDH/Lg+vA52g/njovmqZLPD9srR0jqBMt2IkweNylyA=",
+  "MapleMonoNL-NF-KR-VF": "sha256-2UwSOL74+Rz2y0TH2+GvNzWtFJ3g/erZtPAgGBOg4go=",
+  "MapleMonoNL-NF-KR": "sha256-k3Gv4nZl6g2P5Moq4EoQX1Se4JvJ/eMC1eqUyrtjnRY=",
+  "MapleMonoNL-NF-TC-unhinted": "sha256-xonDHB/oHaC9+wrsLtvIrZIadJf/VDQvERQtYzEhXuQ=",
+  "MapleMonoNL-NF-TC-VF": "sha256-RDbF12ig7413YeOSRW9yASkkcvY1RCepcb/1H2box5E=",
+  "MapleMonoNL-NF-TC": "sha256-FQmj5FlqcHUjXjZyPdwz3m3VM9HqSuYJ332vBdD0/U4=",
+  "MapleMonoNL-NF-unhinted": "sha256-hiR2NdmO3u6fuTd4A42voO4X25GDMhpOQqKWKat6KLg=",
+  "MapleMonoNL-NF-VF": "sha256-sLNX6clLgPiZgRvwLJvjkic+F5coW6mzq4E+IvuXJsI=",
+  "MapleMonoNL-NF": "sha256-FgkYAL7EokMIvgqYz67E+O08cfSFb18oljEPjiG1cW0=",
+  "MapleMonoNL-NFMono-unhinted": "sha256-qccR8wtrF9LajakJc+JV7U2G51UtVOnQaHKYizQGOBM=",
+  "MapleMonoNL-NFPropo-unhinted": "sha256-/WXgQCi2lyW2e4QX9PKrXm4YBwPaBE+7BGhsmBmPg94=",
+  "MapleMonoNL-OTF": "sha256-zF1U1xWqRLIEC8cxMxZZoFbL9hqJGWku3MmFWew+jOU=",
+  "MapleMonoNL-TTF-AutoHint": "sha256-7NhKAGyqFNtKiH5OkamUWlQT7Xlk1fBXZXa2ntkYTsw=",
+  "MapleMonoNL-TTF": "sha256-T9NVfS2ZqzdacNF5z+fBCpYr0E9+LZhKKRbuemD9oZ0=",
+  "MapleMonoNL-VF": "sha256-av4bfa5/nwA0FysH++iF2Hyis65mp4zHYrSN7GQXt7c=",
+  "MapleMonoNL-Woff2": "sha256-UpYd/Dbh7L8xjGW0PLo49kLitXHuavIbZsppFcPI3B0=",
+  "MapleMonoNLSL-NF-CN-unhinted": "sha256-24AeNk9oF5zJldEHzhj+3gwKrfFs1q6Ac/Acenfax/Q=",
+  "MapleMonoNLSL-NF-CN-VF": "sha256-Kzm19NwDBF2xR/t4ewVVpnI7JoBud7V4MkZhLh1lNdE=",
+  "MapleMonoNLSL-NF-CN": "sha256-Pn7+3rJ0xs47t1AUvtTpfbZqsrLrk8erorptqhsj3J0=",
+  "MapleMonoNLSL-NF-JP-unhinted": "sha256-imOooapbmEvXHlk2g94ydkNXYHDu7x1sv+eSuwG4dsQ=",
+  "MapleMonoNLSL-NF-JP-VF": "sha256-r1u0QrNL4F7tqRqixvQimWsy1DLnanKawEPdd1Ki0+M=",
+  "MapleMonoNLSL-NF-JP": "sha256-TbL/7/QAbPQAisUS5dEd8i+Rf8hj+yy29KKxraOpQSE=",
+  "MapleMonoNLSL-NF-KR-unhinted": "sha256-O1oZ55KMo1mQotPV3LlkEYaSo/61TBrJtbS2qyMPyb4=",
+  "MapleMonoNLSL-NF-KR-VF": "sha256-FTI0qC5dmbPBxp59teh7sLt5jXgObkYreq+KQSxjk58=",
+  "MapleMonoNLSL-NF-KR": "sha256-bhUC6AnJBr0WP2KqXjuYS456+ip3ai0SsGU4UP/Wtak=",
+  "MapleMonoNLSL-NF-TC-unhinted": "sha256-+ykDFTFi3UAr7zm7NNYlKAb1n2/Fc5WiTQ32zmsMY4Y=",
+  "MapleMonoNLSL-NF-TC-VF": "sha256-O1wIsRgbA7eImGSa+/GPUBzDuScxHztw7wklAhffKRU=",
+  "MapleMonoNLSL-NF-TC": "sha256-VGCXJ1VmIH8yO9ObzneBOPDPV12W6lOJBPhIB9CsFKc=",
+  "MapleMonoNLSL-NF-unhinted": "sha256-0S9oFDKJAqws43G08G9NVXAN7+XcFFIdocRMTOBWWKE=",
+  "MapleMonoNLSL-NF-VF": "sha256-d8M6WFMBBs9lAWOua+LPFyKE1+iczGPL8NWe+H0bO/I=",
+  "MapleMonoNLSL-NF": "sha256-yQIBpuFgyctPxDT/KNx6yTlMP80akrGQTdfBYBrN+OE=",
+  "MapleMonoNLSL-NFMono-unhinted": "sha256-oZp0p5n6RxQHcKdEC0YGNTkGG8dfkfGHzTSITJoJWlA=",
+  "MapleMonoNLSL-NFPropo-unhinted": "sha256-uouwikpoqHOraaF0tf0HkHJkpYWAczPxcUCtQZsfxtk=",
+  "MapleMonoNLSL-OTF": "sha256-Efx+78vUidjTCzc+ykB/41bMpzMUf5ykO9SYZsE01o4=",
+  "MapleMonoNLSL-TTF-AutoHint": "sha256-vbpwdI//y+ixyVjkTPq7+82lecqWQd9JYiFO3EeKWvw=",
+  "MapleMonoNLSL-TTF": "sha256-jD+qbg/XkAnlm0mC4KURr2Cb43GYALTeb/7FtrE9igU=",
+  "MapleMonoNLSL-VF": "sha256-1aDRJ08TdwxHiQMq/WY+53UMY6aHrFFGiPtjY2o9sec=",
+  "MapleMonoNLSL-Woff2": "sha256-JiXIZt5oXQUyx0bJ+nxwQYUX/+e2Lai5WuzKzPQSE/E=",
+  "MapleMonoNormal-NF-CN-unhinted": "sha256-A+znVpAo23+UrVs6IpHfuIgnO+CjcyJWb7moUb01x9w=",
+  "MapleMonoNormal-NF-CN-VF": "sha256-NKvACzYOyVzx2FUpl8YlVKwWYZOqWC53tJOxfGym7jE=",
+  "MapleMonoNormal-NF-CN": "sha256-5NBCrCr5Zcy54t9TT7avAGhug1LuyLuAKZ/jXkg8ucs=",
+  "MapleMonoNormal-NF-JP-unhinted": "sha256-X9pDJS5CAdm9HuG0i7cpYh/Jp8KiCKhsaHtPnNTsiVU=",
+  "MapleMonoNormal-NF-JP-VF": "sha256-eM3KUiCMB7isfH75aDxKWWR1ZJIh7YzeFxtQxtBQXEw=",
+  "MapleMonoNormal-NF-JP": "sha256-AQQdfoJJfuqN6Jz1gV6+60/C19s/Cup0wWqHTUkljEo=",
+  "MapleMonoNormal-NF-KR-unhinted": "sha256-GS1afFdbrNgDSkWsC1qjNxU6cMci29vErMLsEsH11Fc=",
+  "MapleMonoNormal-NF-KR-VF": "sha256-yg4XbfALmYqowK9UujJV6wfwsARgzr5Byv5q/FZkVAo=",
+  "MapleMonoNormal-NF-KR": "sha256-yoiv9j5AY5s5uLvMY/zjh6nTWc6Cqzw18lEErbVUNns=",
+  "MapleMonoNormal-NF-TC-unhinted": "sha256-EYDgF0Hg67RsxLA7bNoruDjFucn+X3DzcmftAigZPIU=",
+  "MapleMonoNormal-NF-TC-VF": "sha256-t64dTnyAiY9HJYFG4G7IwWWqCh4ZU2YQZw2dyayma8Q=",
+  "MapleMonoNormal-NF-TC": "sha256-kWFOGmgblJgb1QHabGP+xnZkmXHxxwgoZI7hzZntVEA=",
+  "MapleMonoNormal-NF-unhinted": "sha256-1EEVc7IHtSCE12P4JLKf/Sd23URH/lxhZ+m+B3OnWwo=",
+  "MapleMonoNormal-NF-VF": "sha256-waoJZI1tYu0vGNdS7ZTpaCHPXGNuNHBGRoU5rUK1jAo=",
+  "MapleMonoNormal-NF": "sha256-47rIa1t3qSYreKd3BzPPnPX1WqZN4R4VBz7V74RE824=",
+  "MapleMonoNormal-NFMono-unhinted": "sha256-5dVg6MgASS3HLqpJg2khxaAwzZvfFDeAuwbhIVKt7dI=",
+  "MapleMonoNormal-NFPropo-unhinted": "sha256-8dxedW6EkMJpr523Uy8hTrKPZhSvJVqsdgs4ebc94FM=",
+  "MapleMonoNormal-OTF": "sha256-l34Se0OObsj3SASP7R3bb6Jhahk/7qydD+JHhJ24V98=",
+  "MapleMonoNormal-TTF-AutoHint": "sha256-5C6sBd8Wm7TwoydQ9t3Pb/+PC9RqNzJvoF1xSRRJaZU=",
+  "MapleMonoNormal-TTF": "sha256-nVctLNBvMRIbbmpsE6/QLvX2eoz6dqlimML+Itc9eTI=",
+  "MapleMonoNormal-VF": "sha256-y4Kc27A1fz/XazdtAj5XpFJGyvCF5NA/P1F8CtO61X8=",
+  "MapleMonoNormal-Woff2": "sha256-4Zd/eEO+3b/h/VhrChfMA8sjMi9PFyMa7D2gmA3qNO4=",
+  "MapleMonoNormalNL-NF-CN-unhinted": "sha256-wODX1O+SA6IHzfYC0fE2OkacfaCbQpyaUxaipv3uV5w=",
+  "MapleMonoNormalNL-NF-CN-VF": "sha256-W9SSLor6fMq9J8xF9tQOT6i2f3UN8Wa7p8VNB0T0cSg=",
+  "MapleMonoNormalNL-NF-CN": "sha256-OdrTlgj0Oj0At9fUrUk86FhK3uTsngffU0nb84hgGDE=",
+  "MapleMonoNormalNL-NF-JP-unhinted": "sha256-1oqflB9F8+HyDao0mt+NZDyWJYIUJvEvojrnYOFM+9E=",
+  "MapleMonoNormalNL-NF-JP-VF": "sha256-rkZcYdG1n1Zv9rwbya43zqTsrmzfX6n6VxZfl6+PUh4=",
+  "MapleMonoNormalNL-NF-JP": "sha256-FGCM8oYSs6VT1lw5UDSo5h5bqgTaHUOUbCS3tAroZ0U=",
+  "MapleMonoNormalNL-NF-KR-unhinted": "sha256-sOb54GLi+KJs8eFsV7LPW9lcXyRAE0y6LoZONRL8Ato=",
+  "MapleMonoNormalNL-NF-KR-VF": "sha256-wYc1Q+Shk2cjrV0iFHD0Ruwew6iDLMnEjD2ZlZ3IXR0=",
+  "MapleMonoNormalNL-NF-KR": "sha256-gmaDW08RIiLa3z4lZf8gcvkayJIuUsR5DtMiFy2YbHU=",
+  "MapleMonoNormalNL-NF-TC-unhinted": "sha256-S0eb3pAP2/sm/21MwoQ1Dhfw/CdlO5a5HE+R3mtYhvA=",
+  "MapleMonoNormalNL-NF-TC-VF": "sha256-e4F/l+YDuCLaojmnAhW0NiAlXerIltVhcSrWFQSYFq4=",
+  "MapleMonoNormalNL-NF-TC": "sha256-d8V/1ABSWDkv53tQ3vyqy1hz7sHjfXrlQSkm1yN1rvk=",
+  "MapleMonoNormalNL-NF-unhinted": "sha256-0KvNRXiDfRA4swocs4yBoxY7nEvFQ0QevhTa3abOlSs=",
+  "MapleMonoNormalNL-NF-VF": "sha256-xUqwTb5PdWFzpaPIwQYXDTUS3yYrLuim8+ZwuoA2zJI=",
+  "MapleMonoNormalNL-NF": "sha256-Gn8lbuxL/znlgDQu7EIeEei7Bo8dn1y6WzXQB1iBO30=",
+  "MapleMonoNormalNL-NFMono-unhinted": "sha256-4ne66GniaB1EJ+pEvn1vDqcMIzTdBLYCBDVh+BJjgoU=",
+  "MapleMonoNormalNL-NFPropo-unhinted": "sha256-KGIG9dNBnvvGqkmPOAd4V9ADc+JcuBzt9UZZpVr0sF4=",
+  "MapleMonoNormalNL-OTF": "sha256-F8o5LqVJWveovzmB8DDRT7Ys+B7ad1tQhK4S6XXO9Kc=",
+  "MapleMonoNormalNL-TTF-AutoHint": "sha256-k+Eym0H+FzzrgKtGXjl+u49oWKbMomTQeYpyZyVsNN8=",
+  "MapleMonoNormalNL-TTF": "sha256-cXhnNicw+dIBk9WEcM7AdeLWsOAumIdUZBmnBGSQ8k4=",
+  "MapleMonoNormalNL-VF": "sha256-ILkJGKzi1DZ3JK7Z9ATlxCs1jU/93UcZs3/8D/OO0HI=",
+  "MapleMonoNormalNL-Woff2": "sha256-y/ft+YOVWybOp4T6JXygJ3ztK0OmgJpQFFxznU03oZk=",
+  "MapleMonoNormalNLSL-NF-CN-unhinted": "sha256-dfB8BMKM4GiI0zVABUhHMVuXG0XNcsPbU2lBdB8H5rk=",
+  "MapleMonoNormalNLSL-NF-CN-VF": "sha256-0CU0H2IKrIVDw9k7iskn8TrR0RBmEp2OdLU49XdShM4=",
+  "MapleMonoNormalNLSL-NF-CN": "sha256-uhnluou65ynappX1pmu3gT37c2KzlHZXvmfeeW/LU4E=",
+  "MapleMonoNormalNLSL-NF-JP-unhinted": "sha256-YdDRCHhP6qf/SvgzvpGz20lj37gKIcmtTTLJat0P7Oc=",
+  "MapleMonoNormalNLSL-NF-JP-VF": "sha256-4/zrcjPiOfLIvV2XCUUoitD4y5nosKAbwY2EocgyeOY=",
+  "MapleMonoNormalNLSL-NF-JP": "sha256-qvKII+Rz6ilIphqPzNYNkA4MKvsegwJ1LqFpYQ7LLaE=",
+  "MapleMonoNormalNLSL-NF-KR-unhinted": "sha256-eRob0zyNUSQ9lwIaRvI6rfNjutcYakaK9lCQBjhKLO0=",
+  "MapleMonoNormalNLSL-NF-KR-VF": "sha256-yKIgoxHqLQX4ZXjB+7tIP6+YnJ1LK3SqNXqYebhLSgw=",
+  "MapleMonoNormalNLSL-NF-KR": "sha256-KGj/kiAQxoXqYEyOTs6n5i6tTZ5hImtM2ioDN0MbDC0=",
+  "MapleMonoNormalNLSL-NF-TC-unhinted": "sha256-THQ9fdUFC3dZAItc/ZO6K7Yh7j9xlDPJHU6BtDglV8Q=",
+  "MapleMonoNormalNLSL-NF-TC-VF": "sha256-XQGwDLfKZKOiMTt9HlhQ8J+R/WXphIi2SjkMftjCrwY=",
+  "MapleMonoNormalNLSL-NF-TC": "sha256-K2xsk6RXViGPmYzNfEVjL1mXS1rNr5EhQ2DOZR+uVxs=",
+  "MapleMonoNormalNLSL-NF-unhinted": "sha256-1xQuTR1JzIQbaVfV9HuQoxKWYdc03TGgLI7ybwBSN6M=",
+  "MapleMonoNormalNLSL-NF-VF": "sha256-C+CC7i2QeAj2VDl/wBBux0barzYTiDTeFcugSkXKt/M=",
+  "MapleMonoNormalNLSL-NF": "sha256-ASQMtSa5W2N5rRUwSy70MDBciDCAMrfYqe1ClYcBdkQ=",
+  "MapleMonoNormalNLSL-NFMono-unhinted": "sha256-WsbNWq70NnoAm2HRTTvN0JGo2+yB3qz6iicIF3cwDZM=",
+  "MapleMonoNormalNLSL-NFPropo-unhinted": "sha256-xXLqTjjeDsZiYtHGvcyBlSZQDTua92iuPDtAgqK86/0=",
+  "MapleMonoNormalNLSL-OTF": "sha256-ouGxHzE/RpZwzrUNQlaLZeNnCbxI2SUrXsFbAd3TJ3E=",
+  "MapleMonoNormalNLSL-TTF-AutoHint": "sha256-4ZMnETw8c4hQAV4u1fKebHD0SxI6ZdV8XEhBWLU+FFo=",
+  "MapleMonoNormalNLSL-TTF": "sha256-1qdeCsWB74Ys9VclbUCnlSgDF9LKGljE2Pm9abSL+xg=",
+  "MapleMonoNormalNLSL-VF": "sha256-uMDDoMIBnxikEc/6GbRHOkUQtCb13Ery8BPpTtOEmr4=",
+  "MapleMonoNormalNLSL-Woff2": "sha256-XbaTScngNoFVdL9e1rfAbFaLTwy/7IA5LA1TW8K6I7s=",
+  "MapleMonoNormalSL-NF-CN-unhinted": "sha256-wE5mG1FKEk8vsjLaI2l643tP90D89PGGdfW2YDRZMhA=",
+  "MapleMonoNormalSL-NF-CN-VF": "sha256-keeDlTcX+7O+ukWaFKaIMszRkOqW7kJe8rUvF7dbANE=",
+  "MapleMonoNormalSL-NF-CN": "sha256-SC//8dl404jjRNic5AtRy44qqeLs4ONbAFzXFkNL2z4=",
+  "MapleMonoNormalSL-NF-JP-unhinted": "sha256-Mkt12Za5Y+0CRP6+CK8Kp3099Wc0s8Sd5M8gXRE+aa4=",
+  "MapleMonoNormalSL-NF-JP-VF": "sha256-E2nRoVCDUHnhuFIPDzx3Dnh+i/6E+DqUYeRj5u8Hc1A=",
+  "MapleMonoNormalSL-NF-JP": "sha256-Fjf6w4gsxWovB8MfLHEWHzfnAWQ/2MX9B+devUGQctI=",
+  "MapleMonoNormalSL-NF-KR-unhinted": "sha256-+f7X2KDr/Xy3vAAZ7FT7MtrVSmucylTvR49cZZG0GkA=",
+  "MapleMonoNormalSL-NF-KR-VF": "sha256-Q/JlCE28QK7vQulSjM89AM4mZDodD3DCT6DGBjKujWU=",
+  "MapleMonoNormalSL-NF-KR": "sha256-r4O93EUBe/ho1w4EWiLQM2mzHZJgVrmaHe3tROZMxAg=",
+  "MapleMonoNormalSL-NF-TC-unhinted": "sha256-ZYMJwt78MCkFeB7bPh/efMxfTTDtmuj80hAl4H1xUEQ=",
+  "MapleMonoNormalSL-NF-TC-VF": "sha256-nF5cG5Xlwt01Y4wb/uCroHnUx1cOcVPdHYqzsT75sUM=",
+  "MapleMonoNormalSL-NF-TC": "sha256-yTI5sN14ycpMXGlxQvk+0FYU2oWwS39uojH9eL8/h5Y=",
+  "MapleMonoNormalSL-NF-unhinted": "sha256-0vVPiWugJNs8YtE2AkYsYhr06FgGPKjUBjyzbswTCGw=",
+  "MapleMonoNormalSL-NF-VF": "sha256-1HmN17RwK0SJY8TIQ7LD9BDIqQQc8R6vQ9xAmINA8Vg=",
+  "MapleMonoNormalSL-NF": "sha256-afj/XDO24pcagFB/3YynaV4jw7Lwj0dHPLpHwgqty4E=",
+  "MapleMonoNormalSL-NFMono-unhinted": "sha256-T2xWLo8GVPerF8X2wXKW48zm19jlcXbupFQ9jhsI3sU=",
+  "MapleMonoNormalSL-NFPropo-unhinted": "sha256-cZC8STsM4mQn+qZJzs0W3nw49bc0yE8CYEdIHb5ObXc=",
+  "MapleMonoNormalSL-OTF": "sha256-DpzLB/kdcAhcs4rFOcJ3BuUgCMNrXh3lXn+rSlDeYWc=",
+  "MapleMonoNormalSL-TTF-AutoHint": "sha256-9IxmFN0vsVG99QGQsislY+gyDRaAlhMcBIo6z41gC34=",
+  "MapleMonoNormalSL-TTF": "sha256-Nzrx98n8lLcSXNPTLX0qVe1eyuLvotAJpVlgp1NPUhg=",
+  "MapleMonoNormalSL-VF": "sha256-l+ZunCREKA+q8tGV73vwtC0Grtw1vn5heMug874fZVE=",
+  "MapleMonoNormalSL-Woff2": "sha256-AYBUbESNL02953uQ4BvW7ENZM+918qMZbTf1ZAYenEI=",
+  "MapleMonoSL-NF-CN-unhinted": "sha256-fiGns0qWbuI7M99D4/e7/HNCzkntkgoSLyrNJUu7Lno=",
+  "MapleMonoSL-NF-CN-VF": "sha256-EeJMtcwV+X/7F17kXupuvK1kJVICto/dACr9kVvmYQM=",
+  "MapleMonoSL-NF-CN": "sha256-lyX9f11Hug4Q6+GczuZE7NfSEBfy046tvoZlV35I49Q=",
+  "MapleMonoSL-NF-JP-unhinted": "sha256-au5+Jb2kpNNpcI/th/w6c52vW1rVuLuhbFgCvTakW/4=",
+  "MapleMonoSL-NF-JP-VF": "sha256-mpx9SnP2OwstZ0JvN+E2kalUUpgr6IIo0T9ZjMZDUyg=",
+  "MapleMonoSL-NF-JP": "sha256-yzfbQmt+s9gknCmLXzqi3AvkX02phrZcqlTjlstn9j8=",
+  "MapleMonoSL-NF-KR-unhinted": "sha256-x6jXRRWwCL7hFqhe0LyiQmYdxZw0Wu6fTTLmPJ11Lrg=",
+  "MapleMonoSL-NF-KR-VF": "sha256-b9Vlsy6jAnRfiQKUxd05zFyRXOJbmiKh98YYuBglZKE=",
+  "MapleMonoSL-NF-KR": "sha256-g2hWAHLAz6YRghQiMes9kU4O4Bt+iBQvyhCV+7bY3T4=",
+  "MapleMonoSL-NF-TC-unhinted": "sha256-tFA0CmdGKEYmAhEVG9wactytOAwJbxKUvtYDfygjjQI=",
+  "MapleMonoSL-NF-TC-VF": "sha256-CQ4qXK0yoXEGb1llx6yBD4UVQ+S4UHVxiyezfsYF33Y=",
+  "MapleMonoSL-NF-TC": "sha256-jncqlBlKQC+RRGE3peU4AhRjFhBawvgBcLyoI92WPgw=",
+  "MapleMonoSL-NF-unhinted": "sha256-ZyClM8c00JDCItROMvLN8Ert/qscm57JZhLQBU+8TkE=",
+  "MapleMonoSL-NF-VF": "sha256-FmgsDFXhpjgQA/Gmw77L8ifXK9QSQEkeIyRBQXPJLog=",
+  "MapleMonoSL-NF": "sha256-uirqqPs4BKHVlHDk6izlIOx9deuZ6XZqVAct3pEmxHE=",
+  "MapleMonoSL-NFMono-unhinted": "sha256-sAaPpi8R+sMkN/sDyXloMtVYK53hztQOmBD/S0c6qh4=",
+  "MapleMonoSL-NFPropo-unhinted": "sha256-Q4cLdTiVbXh31k+AKWmUVW7iY2t52mFM60Tfr00CXVo=",
+  "MapleMonoSL-OTF": "sha256-CP5jLf8Sa31AAAk4LeEK6GjfBlF9vWZ3Shxn8oKUozE=",
+  "MapleMonoSL-TTF-AutoHint": "sha256-lDzQOHWzRzMbdS4cL5zwnRHEipEbBc3x3TmtKzd14bc=",
+  "MapleMonoSL-TTF": "sha256-BnWQRTPDwMa47D4lAmH4MxCbInkyKh/jHN024xyjsRU=",
+  "MapleMonoSL-VF": "sha256-wVohkDqIwMm7z7/jFiBjHOklGJVp7eNb/mhh9Rm7rHo=",
+  "MapleMonoSL-Woff2": "sha256-SYgjz7aPNqKJxKpQ22v2cJWp6CeU8SIHMj0LSdU1byI="
 }
diff --git a/pkgs/data/fonts/maple-font/update.py b/pkgs/data/fonts/maple-font/update.py
index 1d3b2f87b4cd..9a4a6e518430 100644
--- a/pkgs/data/fonts/maple-font/update.py
+++ b/pkgs/data/fonts/maple-font/update.py
@@ -24,26 +24,16 @@ def process_github_release(url, token=None):
     release_data = response.json()
     assets = release_data.get('assets', [])
     result = {}
-    sha256_pattern = re.compile(r"^[a-fA-F0-9]{64}$")
     for asset in assets:
-        if not asset['name'].endswith('.sha256'):
+        if asset['name'] == "release-manifest.json":
             continue
-        download_url = asset['browser_download_url']
-        content_response = requests.get(download_url, headers=headers)
-        if content_response.status_code != 200:
-            raise RuntimeError(
-                f"Failed to download {asset['name']}: "
-                f"{content_response.status_code} {content_response.text}"
-            )
-        hex_hash = content_response.text.strip()
-        if not sha256_pattern.match(hex_hash):
-            raise ValueError(f"Invalid SHA256 format in {asset['name']}")
+        hex_hash = asset['digest'].split(':')[1]
         try:
             byte_data = bytes.fromhex(hex_hash)
             base64_hash = base64.b64encode(byte_data).decode('utf-8')
         except Exception as e:
             raise RuntimeError(f"Error processing {asset['name']}: {str(e)}")
-        filename = asset['name'][:-7]
+        filename = asset['name'][:-4]
         result[filename] = f"sha256-{base64_hash}"
     output_file = f"{repo}_{tag}_hashes.json"
     with open(output_file, 'w', encoding='utf-8') as f:
