From: "Joseph Stahl" <1269177+josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] recyclarr: 8.2.1 -> 8.5.0
Date: Sun, 22 Feb 2026 21:41:29 +0000
Message-ID: <493140.patch.75430f0a9e38@nixpkgs.nixlore.dev>
In-Reply-To: <493140@nixpkgs.nixlore.dev>
References: <493140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493140/commits/75430f0a9e383b914b902367466da2234e6e13df
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/recyclarr/deps.json   | 147 ++++++++++++++++++++++----
 pkgs/by-name/re/recyclarr/package.nix |   4 +-
 2 files changed, 128 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/re/recyclarr/deps.json b/pkgs/by-name/re/recyclarr/deps.json
index 11355d5f23cd..b4a6b50dc133 100644
--- a/pkgs/by-name/re/recyclarr/deps.json
+++ b/pkgs/by-name/re/recyclarr/deps.json
@@ -14,6 +14,11 @@
     "version": "9.0.0",
     "hash": "sha256-9H9NGKwigUQ0x2pbCM3cgJXJsbZVzY7BvQRfa5sSi5g="
   },
+  {
+    "pname": "Autofac.Extensions.DependencyInjection",
+    "version": "10.0.0",
+    "hash": "sha256-ACQwFG8a5LMoqGyHI/YpwVyXZQYqM5+wnk0q2BbGVZ4="
+  },
   {
     "pname": "Autofac.Extras.AggregateService",
     "version": "6.1.2",
@@ -46,8 +51,8 @@
   },
   {
     "pname": "AwesomeAssertions",
-    "version": "9.3.0",
-    "hash": "sha256-fDeiJP9vRWiwOcPfEcAybMXkp6Yk8abh8M1fust3agg="
+    "version": "9.4.0",
+    "hash": "sha256-gLWp+EsvjnjOckSklok9c/kQhIViBG/VfUEJTUGWYNI="
   },
   {
     "pname": "AwesomeAssertions.Analyzers",
@@ -79,6 +84,11 @@
     "version": "8.0.0",
     "hash": "sha256-Gwqyodb0UVbrnV5GlEiTyKYSDqhRHjN9/UZBwkh4vnM="
   },
+  {
+    "pname": "CSharpier",
+    "version": "1.2.6",
+    "hash": "sha256-SaBHGaaeg/1c4okHN1Pn8caGZgfLJ/KsGRqgUiAqKlQ="
+  },
   {
     "pname": "Docker.DotNet.Enhanced",
     "version": "3.131.1",
@@ -100,25 +110,25 @@
     "hash": "sha256-lyAUmtH266O3GsYQUwNKjeDM2Fq3vs8EsQRxT5AxVRs="
   },
   {
-    "pname": "Flurl",
-    "version": "4.0.0",
-    "hash": "sha256-qCbO6ELAw+OP/RyrJhrxys5b+Kk2xR4RbzpLOsZYheg="
-  },
-  {
-    "pname": "Flurl.Http",
-    "version": "4.0.2",
-    "hash": "sha256-V1tlyjoCB9ZyTiwEV3ZYiSP/0q2R2+bqRI+wZLVJATA="
+    "pname": "GitVersion.MsBuild",
+    "version": "6.6.0",
+    "hash": "sha256-LCaB96Y73kAb36XHXZFYeMRtVOpEZ3Q/OWon9hHgr4k="
   },
   {
-    "pname": "GitVersion.MsBuild",
-    "version": "6.5.1",
-    "hash": "sha256-MiY12gfJG5F2H08Hq8DF0Y/jgPoyZcEcdnuTQ5NKUXE="
+    "pname": "GitVersion.Tool",
+    "version": "6.6.0",
+    "hash": "sha256-XyrBM9n1plXqh2u1+MIuTjOkGy4L9b0c4b0u++yKjoc="
   },
   {
     "pname": "JetBrains.Annotations",
     "version": "2025.2.4",
     "hash": "sha256-YJpS77UH9tTETCKHr5M+bQOax1BLPFqIr/i+KLN9tEI="
   },
+  {
+    "pname": "JetBrains.ReSharper.GlobalTools",
+    "version": "2025.3.3",
+    "hash": "sha256-0UnVAYwDl6sOV08SgQUuJu5wypf4uJvBnoPwYWX6G30="
+  },
   {
     "pname": "Microsoft.ApplicationInsights",
     "version": "2.23.0",
@@ -126,23 +136,93 @@
   },
   {
     "pname": "Microsoft.CodeCoverage",
-    "version": "18.0.1",
-    "hash": "sha256-G6y5iyHZ3R2shlLCW/uTusio/UqcnWT79X+UAbxvDQY="
+    "version": "18.3.0",
+    "hash": "sha256-fqKglbYvEb/77+rmUvLyLZSwROM1P9OW03Ub307WYZ8="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration",
+    "version": "10.0.3",
+    "hash": "sha256-Qeh/7eMiP/RHekoK3LoIRYHEP7vPKWn/i3cTZiRQlIM="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.Abstractions",
+    "version": "10.0.3",
+    "hash": "sha256-OfcPeDv7RJvvv7ns+wCMAQCdG/He2KtxV6MRlwvp35I="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.Binder",
+    "version": "10.0.3",
+    "hash": "sha256-XBHZjXmKz8W55kdqZSx1Ylxr1bQtekVPt6bcxRO1u3k="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection",
+    "version": "10.0.3",
+    "hash": "sha256-h/wiSaVtRCIGdkv6/soA41Dhdlmu2I9hjv/swP8OjDk="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
+    "version": "10.0.3",
+    "hash": "sha256-ShB94jEtsq5X5r6xDZQ+wotZYG3OPKOCHNGy4B7NVFs="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
+    "version": "8.0.1",
+    "hash": "sha256-lzTYLpRDAi3wW9uRrkTNJtMmaYdtGJJHdBLbUKu60PM="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
     "version": "8.0.2",
     "hash": "sha256-UfLfEQAkXxDaVPC7foE/J3FVEXd31Pu6uQIhTic3JgY="
   },
+  {
+    "pname": "Microsoft.Extensions.Diagnostics",
+    "version": "10.0.3",
+    "hash": "sha256-bTzYc76SUeDINYSgvmA3UrGTBOKy7Ndli5aay4YMRLQ="
+  },
+  {
+    "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
+    "version": "10.0.3",
+    "hash": "sha256-JglKtC6+jfiggRUU5AXC6mR0cW1t3M33wR7WXKyJjBs="
+  },
+  {
+    "pname": "Microsoft.Extensions.Http",
+    "version": "10.0.3",
+    "hash": "sha256-K64IcsNAP6Vc3e60MCE43KB4oj0XFA4OhaIfJCpKmFg="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging",
+    "version": "10.0.3",
+    "hash": "sha256-UmpmoOaxBJlm4FL6pGtRXKK+8YYj5hE/59ox2vGZl+A="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Abstractions",
+    "version": "10.0.3",
+    "hash": "sha256-lIStSIPTxaoCRoUBHsBPXZbuVj5io02390Wkyepyflw="
+  },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
     "version": "8.0.3",
     "hash": "sha256-5MSY1aEwUbRXehSPHYw0cBZyFcUH4jkgabddxhMiu3Q="
   },
+  {
+    "pname": "Microsoft.Extensions.Options",
+    "version": "10.0.3",
+    "hash": "sha256-KDYaVBSdNEuhs3U164RV0n20cjwrpi7uI71B0j/UFsA="
+  },
+  {
+    "pname": "Microsoft.Extensions.Options.ConfigurationExtensions",
+    "version": "10.0.3",
+    "hash": "sha256-Wia7KiEYjMilkXSDmsY7edXvtvUFw7kppv/J/cYMPXo="
+  },
+  {
+    "pname": "Microsoft.Extensions.Primitives",
+    "version": "10.0.3",
+    "hash": "sha256-w0G+IW9kz70ug1BEuJTeS1N7werQhms3gQl6ODzNIpQ="
+  },
   {
     "pname": "Microsoft.NET.Test.Sdk",
-    "version": "18.0.1",
-    "hash": "sha256-0c3/rp9di0w7E5UmfRh6Prrm3Aeyi8NOj5bm2i6jAh0="
+    "version": "18.3.0",
+    "hash": "sha256-o2bILLF5i+XUoi8xZYgolU3CxLTdql5R/tEVWVnKFPU="
   },
   {
     "pname": "Microsoft.NETCore.Platforms",
@@ -184,10 +264,15 @@
     "version": "18.0.1",
     "hash": "sha256-oJbS7SZ46RzyOQ+gCysW7qJRy7V8RlQVa5d8uajb91M="
   },
+  {
+    "pname": "Microsoft.TestPlatform.ObjectModel",
+    "version": "18.3.0",
+    "hash": "sha256-3Y3OxAQsXl6sunQlSjfq31aLWykHQTj2o/TOVI/uy88="
+  },
   {
     "pname": "Microsoft.TestPlatform.TestHost",
-    "version": "18.0.1",
-    "hash": "sha256-OXYf5vg4piDr10ve0bZ2ZSb+nb3yOiHayJV3cu5sMV4="
+    "version": "18.3.0",
+    "hash": "sha256-OkR+XvipAHPQbHywTwN8lVcMpyRs2MUJKCxJ5OfKAFk="
   },
   {
     "pname": "NETStandard.Library",
@@ -211,8 +296,8 @@
   },
   {
     "pname": "NUnit",
-    "version": "4.4.0",
-    "hash": "sha256-5geF5QOF+X/WkuCEgkPVKH4AdKx4U0olpU07S8+G3nU="
+    "version": "4.5.1",
+    "hash": "sha256-+BO4kpkiPEvC4R2wyqV/QMjpKc6jcGwARyc3Bk9skPU="
   },
   {
     "pname": "NUnit.Analyzers",
@@ -229,6 +314,26 @@
     "version": "3.4.5",
     "hash": "sha256-GS6njxeBRH0avSmrFjuEw2tNPWg8Sa/P6BplHsjmFNI="
   },
+  {
+    "pname": "Refit",
+    "version": "10.0.1",
+    "hash": "sha256-oS6MCd4cvhXlJCKMy6Dlr9gjxx0VUGaXG/reKrxKK7M="
+  },
+  {
+    "pname": "Refit.HttpClientFactory",
+    "version": "10.0.1",
+    "hash": "sha256-xn7mqLxfVpTq8EmDiKvbj/zGWupw/SabxQMmJRKOY9U="
+  },
+  {
+    "pname": "Refitter.MSBuild",
+    "version": "1.7.3",
+    "hash": "sha256-S7L3kPkBRO1rfsNKn2FDhB5qalG0UrRCmPcoCmeOF7w="
+  },
+  {
+    "pname": "Riok.Mapperly",
+    "version": "4.3.1",
+    "hash": "sha256-d74yBUNIctXpbbJNyWVApH+kV1N3XEQvlo3MFln1oKY="
+  },
   {
     "pname": "Serilog",
     "version": "4.3.1",
diff --git a/pkgs/by-name/re/recyclarr/package.nix b/pkgs/by-name/re/recyclarr/package.nix
index 50d62530d6bb..e612164461b4 100644
--- a/pkgs/by-name/re/recyclarr/package.nix
+++ b/pkgs/by-name/re/recyclarr/package.nix
@@ -9,13 +9,13 @@
 }:
 buildDotnetModule (finalAttrs: {
   pname = "recyclarr";
-  version = "8.2.1";
+  version = "8.5.0";
 
   src = fetchFromGitHub {
     owner = "recyclarr";
     repo = "recyclarr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pC9HvJQXB1pBAZ7kXRPQaMgZnXoRh96QLsOzwO8CzNE=";
+    hash = "sha256-aN3dbRulRPb+252/tBey91SJRweDxZSkK11hKWci83k=";
   };
 
   projectFile = "Recyclarr.slnx";
