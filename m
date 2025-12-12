From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] smtp4dev: 3.10.3 -> 3.11.0
Date: Fri, 12 Dec 2025 22:23:38 +0000
Message-ID: <470269.patch.f3b25c477e6c@nixpkgs.nixlore.dev>
In-Reply-To: <470269@nixpkgs.nixlore.dev>
References: <470269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470269/commits/f3b25c477e6c8abe1f447fd41ca3b8ded98129a1
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a7df525a9950e8312d014c21724c470724842180)
---
 pkgs/by-name/sm/smtp4dev/deps.json   | 196 ++++++++++++++++-----------
 pkgs/by-name/sm/smtp4dev/package.nix |   6 +-
 2 files changed, 121 insertions(+), 81 deletions(-)

diff --git a/pkgs/by-name/sm/smtp4dev/deps.json b/pkgs/by-name/sm/smtp4dev/deps.json
index a9645096e9a7..40de6f06d71f 100644
--- a/pkgs/by-name/sm/smtp4dev/deps.json
+++ b/pkgs/by-name/sm/smtp4dev/deps.json
@@ -11,8 +11,8 @@
   },
   {
     "pname": "BouncyCastle.Cryptography",
-    "version": "2.5.1",
-    "hash": "sha256-ISDd8fS6/cIJIXBFDd7F3FQ0wzWkAo4r8dvycb8iT6c="
+    "version": "2.6.1",
+    "hash": "sha256-0NNwK/UZlnIK4Nb7bs4ya0XfoVluKQPUVQvaR88UHKo="
   },
   {
     "pname": "CommandLiners",
@@ -31,8 +31,8 @@
   },
   {
     "pname": "dotnet-ef",
-    "version": "8.0.15",
-    "hash": "sha256-a/Wb9PIfyBLs0d8VOUQdEvxk73i8nlvd1kCCqOpEHs8="
+    "version": "8.0.22",
+    "hash": "sha256-NBMB7Z3gbxP2UNroR1s2thYO+bMBmBBZRVSOa9vKyVY="
   },
   {
     "pname": "DotNet.Glob",
@@ -41,8 +41,8 @@
   },
   {
     "pname": "EntityFramework",
-    "version": "6.5.0",
-    "hash": "sha256-WZ4AI6XjyMMIDw6y3ggz5lym4ihmFTndInt35ij9E0k="
+    "version": "6.5.1",
+    "hash": "sha256-dJDJ3hNv77RRuKfvcVOptGmSdohov8FtSeEfvNF/hJk="
   },
   {
     "pname": "Esprima",
@@ -54,10 +54,15 @@
     "version": "8.0.200",
     "hash": "sha256-wjYiedFiqOTKaM4mF6uT9kc/yKDJ78mqfw9qLoBFHOw="
   },
+  {
+    "pname": "Html2Markdown",
+    "version": "6.1.0.2",
+    "hash": "sha256-r8tXLN6rkOCW+Tae+etAgP3MGkW8mQFQetR1ual6trM="
+  },
   {
     "pname": "HtmlAgilityPack",
-    "version": "1.12.1",
-    "hash": "sha256-qravAvCdB/KjWujRk2GL/kGre/B9XVAP+jewICxiKKo="
+    "version": "1.12.4",
+    "hash": "sha256-58ohjvtRXFwfY46Hny9GWL2r6KwZzkJWHFXwIWjkaHU="
   },
   {
     "pname": "Humanizer.Core",
@@ -76,23 +81,23 @@
   },
   {
     "pname": "LinqKit",
-    "version": "1.3.8",
-    "hash": "sha256-kX82JIKz2mNK11na8M84ChWgrdBhhB0Zd+JhL4FmR1U="
+    "version": "1.3.9",
+    "hash": "sha256-qfX4HyvFWk54mvJ6klDO3XbXyll9i/N7O/09qWV2eJ8="
   },
   {
     "pname": "LinqKit.Core",
-    "version": "1.2.8",
-    "hash": "sha256-7PTxzw8n3vpmNKJlumOwL5eWGM7nmdC4oomPTKlm7LE="
+    "version": "1.2.9",
+    "hash": "sha256-JZvxc0pmLVLeEzIFRVlkq0/ivZ1POawqDQYc07USves="
   },
   {
     "pname": "MailKit",
-    "version": "4.11.0",
-    "hash": "sha256-T41OHePMaYkd7rRP2ytMfEjaD+bpJ65yWBJJuvs7y18="
+    "version": "4.14.1",
+    "hash": "sha256-YSEcfyYVskwJX6xa13wGW4JgHn0VpD04CtUiAGn3et0="
   },
   {
     "pname": "Microsoft.AspNetCore.Hosting.WindowsServices",
-    "version": "8.0.15",
-    "hash": "sha256-HqNCXJfBZxbtCf94EirLczAl8bsHhmIAzFIFsEjBspE="
+    "version": "8.0.22",
+    "hash": "sha256-GiFLzCpOIE1e7B9KsTwWVudPEonnPub+e8mZEI8ir2I="
   },
   {
     "pname": "Microsoft.AspNetCore.SpaServices.Extensions",
@@ -166,53 +171,48 @@
   },
   {
     "pname": "Microsoft.Data.Sqlite.Core",
-    "version": "8.0.15",
-    "hash": "sha256-JWnPERvxWL+5n0dQh+s9zhkWL1gnGexq8LpBszAIaco="
+    "version": "8.0.22",
+    "hash": "sha256-IkNJ8ZWhfDe4zyha/TGmrkehj47HVLNCM9T3HWKAIUY="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore",
-    "version": "8.0.15",
-    "hash": "sha256-C5TRzSpdH11L+slXG3Gxmhtjl76DGlaKl3G9k9G6giQ="
+    "version": "8.0.22",
+    "hash": "sha256-PYPUupElE4UocZbP3Tx6OWxJC0+FbDCpOLEbhN/ikFk="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Abstractions",
-    "version": "8.0.15",
-    "hash": "sha256-QM0bhIyoBR8j9epa8eoFhtf/fA7u2dW3vU1tfneNsr0="
+    "version": "8.0.22",
+    "hash": "sha256-N+2V4ZLNOgHZkHS0ONiMfbVjATCzzC7qi+69ak2N9sY="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Analyzers",
-    "version": "8.0.15",
-    "hash": "sha256-SVQd3sX0TjNz1kXN4PVWdThyyWpzE8JC0ch5vKVSDKE="
+    "version": "8.0.22",
+    "hash": "sha256-HtB1hTZlz9qEAv2Y0B/o+aRSS+M7XOsTQxoCNpB3Opk="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Design",
-    "version": "8.0.15",
-    "hash": "sha256-G+A43Fv8cqdbg3SKewEKs2NTItBCjELdhVQCtYwEu3U="
+    "version": "8.0.22",
+    "hash": "sha256-fhMgHA7BcxuBtC2QCd4hHv9g5wHgDPY3sUaX/tuT4fI="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.InMemory",
-    "version": "8.0.15",
-    "hash": "sha256-iQwlHSclsftdgYnlYODBbeP1I9mWiVM8f3whPtWYrtk="
+    "version": "8.0.22",
+    "hash": "sha256-JJk1apU1tZO3jAgPuOWuZwX3Fe6g+jl518zdFySO3HQ="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Relational",
-    "version": "8.0.15",
-    "hash": "sha256-U+pLbWgYmi+2JhGUkYa/ZdU89IutJewGRNA3TrP4vjk="
+    "version": "8.0.22",
+    "hash": "sha256-XCXbuMmLZkn4q6xNDCFjmJbez/T/UVHqdl2VJDq9ckA="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Sqlite",
-    "version": "8.0.15",
-    "hash": "sha256-Pc7/YnigKXfAZQE1Rb2awo1YHYz48knv7WMeaKP9QjY="
+    "version": "8.0.22",
+    "hash": "sha256-RdMVfrpcdrYiQ2R9RWPzGwBfgkkNIyb6HlWSrVoZYy0="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Sqlite.Core",
-    "version": "8.0.15",
-    "hash": "sha256-MwbVFf22PLUZvMxAm5+ooAoYP7UsPvnX6mYkU4C9RLU="
-  },
-  {
-    "pname": "Microsoft.Extensions.ApiDescription.Server",
-    "version": "8.0.14",
-    "hash": "sha256-mfNB1+5kcIr8burRrsr5LR5pVEAISQ8o9m8FrCtye3M="
+    "version": "8.0.22",
+    "hash": "sha256-hfmIbkhF80gcb9X0jTC4g5uoWhSsa+KCov39B1tBb2I="
   },
   {
     "pname": "Microsoft.Extensions.Caching.Abstractions",
@@ -354,11 +354,6 @@
     "version": "8.0.0",
     "hash": "sha256-uQSXmt47X2HGoVniavjLICbPtD2ReQOYQMgy3l0xuMU="
   },
-  {
-    "pname": "Microsoft.Extensions.FileProviders.Embedded",
-    "version": "8.0.0",
-    "hash": "sha256-TueGeSls8KFgMavmAqPyd4irQ61yKm0+W6GAru6Leuw="
-  },
   {
     "pname": "Microsoft.Extensions.FileProviders.Physical",
     "version": "2.1.0-preview1-final",
@@ -581,8 +576,8 @@
   },
   {
     "pname": "Microsoft.TypeScript.MSBuild",
-    "version": "5.8.3",
-    "hash": "sha256-zL02BnZRCc5v1GUmzhaL1TnUq9+8Vkz5rGDPt+7CkD8="
+    "version": "5.9.3",
+    "hash": "sha256-oDNZi8D8CFUl1QM80n1a0GIZW7+o9NSQ/qDxkhlsFIA="
   },
   {
     "pname": "Microsoft.VisualStudio.Web.CodeGeneration.Contracts",
@@ -621,8 +616,8 @@
   },
   {
     "pname": "MimeKit",
-    "version": "4.11.0",
-    "hash": "sha256-UTP+pfP3q4X65/KNGBTkHo4KZjeHZ10dQbr58Qf42iQ="
+    "version": "4.14.0",
+    "hash": "sha256-06dqA6w2V2D+miq387smCuJ/8fk1FVc0rvRjmglAWyM="
   },
   {
     "pname": "Mono.Options",
@@ -636,8 +631,8 @@
   },
   {
     "pname": "Namotion.Reflection",
-    "version": "3.4.2",
-    "hash": "sha256-iaQrE5VwRHqXOyzym4vY3+4aDw6eswN5P3LDd3FoFZk="
+    "version": "3.4.3",
+    "hash": "sha256-4M0llvgnQRbO7RmM71TRrhMYa9ygzPDzHCOR29gsVdU="
   },
   {
     "pname": "NETStandard.Library",
@@ -666,53 +661,58 @@
   },
   {
     "pname": "NJsonSchema",
-    "version": "11.3.2",
-    "hash": "sha256-x+vNknToh2X1qk7NmsQEUWCoEJ5CGc1b9XNOrIbCOLc="
+    "version": "11.5.2",
+    "hash": "sha256-pG9IJqK7xrQSyeHDkBOtxLLkZ+DSEXSb2P2rhkczYsM="
   },
   {
     "pname": "NJsonSchema.Annotations",
-    "version": "11.3.2",
-    "hash": "sha256-MWC0Hvd6knCAjViSKOY7lugxGbVEcn3lyzEUO5unphQ="
+    "version": "11.5.2",
+    "hash": "sha256-ZLdV/B6KBIC9coxcGA2iBDYT2vajbTS29AlbitVo3uc="
   },
   {
     "pname": "NJsonSchema.NewtonsoftJson",
-    "version": "11.3.2",
-    "hash": "sha256-jIRsXWHVNmWgz2WlmiJnfyXNofwrrdkLVlx4x3PPPlM="
+    "version": "11.5.2",
+    "hash": "sha256-arWHhMrKAkVn/x5n1cCMAYZd7q2RgyWK6UOVMvKT/dk="
   },
   {
     "pname": "NJsonSchema.Yaml",
-    "version": "11.3.2",
-    "hash": "sha256-7IzmfufXlhTZoESAIsd5zqBZ/x30tAAZl9Bx/m3QaxA="
+    "version": "11.5.2",
+    "hash": "sha256-AXerqLICqMPCLZNimbIDnUhnCIo4ReGyzWRGvoANjZs="
+  },
+  {
+    "pname": "NStack.Core",
+    "version": "1.1.1",
+    "hash": "sha256-yt1t7NqwzegHtpeI7aT8G0mTmZ7MLn65qhyBwkwcOwg="
   },
   {
     "pname": "NSwag.Annotations",
-    "version": "14.4.0",
-    "hash": "sha256-NbAAQ+tlgi+/766JeEsD+W6SQMEHy2qyTsoMlxvuuo8="
+    "version": "14.6.3",
+    "hash": "sha256-wRbGOhhkuKsdoh5avsLITfaA/LogEkZqq2N8YQ012zo="
   },
   {
     "pname": "NSwag.AspNetCore",
-    "version": "14.4.0",
-    "hash": "sha256-3nMNWDrr6k6q5vaskxWc6oioUkLoyJciZ4ocyW5oN+w="
+    "version": "14.6.3",
+    "hash": "sha256-MddseEM+ACh9orRjTsOWnYELjUI5P4DLzh1/aCOtCrg="
   },
   {
     "pname": "NSwag.Core",
-    "version": "14.4.0",
-    "hash": "sha256-l1nBCyf/ed2Xm8Yk5TL3ni8kQxQSAf0ajAfwaAL3/6I="
+    "version": "14.6.3",
+    "hash": "sha256-5kjVMRUDfvndcwfhTNygbWsgPusN9EzZrMJEZlJ8Rr8="
   },
   {
     "pname": "NSwag.Core.Yaml",
-    "version": "14.4.0",
-    "hash": "sha256-YBlNeIqgZgcYvf/VvJXelTIxDCRqyPJPo7ZzTIo16ak="
+    "version": "14.6.3",
+    "hash": "sha256-uruduhlp/UPvoY7BSp1tNz0rC74yj3/7UDeNYxcjp3Q="
   },
   {
     "pname": "NSwag.Generation",
-    "version": "14.4.0",
-    "hash": "sha256-DH7C00KVAiv6i8lJxNAzkDtuNHykyGQAfgT6MAbeBko="
+    "version": "14.6.3",
+    "hash": "sha256-Yswpger7gs/btXUbH802XCEx402CdgwUIjaj9x2nMus="
   },
   {
     "pname": "NSwag.Generation.AspNetCore",
-    "version": "14.4.0",
-    "hash": "sha256-YT2v9ddGAFk8gMj1aQ2yHOK3UWX3mcIoGYWBl+OsJ2s="
+    "version": "14.6.3",
+    "hash": "sha256-jiOcrEG2yX02N94zkB3A8jxW0eMTKcxUDQPOvWtkeDU="
   },
   {
     "pname": "NuGet.Frameworks",
@@ -996,14 +996,34 @@
   },
   {
     "pname": "Serilog",
-    "version": "4.2.0",
-    "hash": "sha256-7f3EpCsEbDxXgsuhE430KVI14p7oDUuCtwRpOCqtnbs="
+    "version": "4.3.0",
+    "hash": "sha256-jyIy4BjsyFXge3aO4GRFAdnX4/rz1MHfBkBDIpCDsTw="
   },
   {
     "pname": "Serilog.AspNetCore",
     "version": "8.0.3",
     "hash": "sha256-ZyBlauyG/7CLTqrbhRalmayFd99d7bimNTMw4hXDR2I="
   },
+  {
+    "pname": "Serilog.Enrichers.Environment",
+    "version": "3.0.1",
+    "hash": "sha256-rBaw7hsAiYaIv+yAfjJR/xX80f58kGj88VDXyLyPoTU="
+  },
+  {
+    "pname": "Serilog.Enrichers.Process",
+    "version": "3.0.0",
+    "hash": "sha256-n8XxHSFPysw+laE9SezFQHcboolPAVxO5gmoRbKqnCQ="
+  },
+  {
+    "pname": "Serilog.Enrichers.Thread",
+    "version": "4.0.0",
+    "hash": "sha256-lo+3ohNHKe/hTq9vGbk29p/OWcNlcyJToGL6EpCJQm8="
+  },
+  {
+    "pname": "Serilog.Expressions",
+    "version": "5.0.0",
+    "hash": "sha256-xpAT8U0pzTvRGa/qBd2M3YOQDD1xgAHCMVN9NEz0L4E="
+  },
   {
     "pname": "Serilog.Extensions.Hosting",
     "version": "8.0.0",
@@ -1016,8 +1036,8 @@
   },
   {
     "pname": "Serilog.Formatting.Compact",
-    "version": "2.0.0",
-    "hash": "sha256-c3STGleyMijY4QnxPuAz/NkJs1r+TZAPjlmAKLF4+3g="
+    "version": "3.0.0",
+    "hash": "sha256-nejEYqJEMG9P2iFZvbsCUPr5LZRtxbdUTLCI9N71jHY="
   },
   {
     "pname": "Serilog.Settings.Configuration",
@@ -1041,8 +1061,8 @@
   },
   {
     "pname": "Serilog.Sinks.File",
-    "version": "5.0.0",
-    "hash": "sha256-GKy9hwOdlu2W0Rw8LiPyEwus+sDtSOTl8a5l9uqz+SQ="
+    "version": "6.0.0",
+    "hash": "sha256-KQmlUpG9ovRpNqKhKe6rz3XMLUjkBqjyQhEm2hV5Sow="
   },
   {
     "pname": "SQLitePCLRaw.bundle_e_sqlite3",
@@ -1066,8 +1086,8 @@
   },
   {
     "pname": "StreamLib",
-    "version": "0.12.0",
-    "hash": "sha256-oAsRU/n575cgAms0AngignhSYPWfVvWvnThYLFz+cNU="
+    "version": "0.12.1",
+    "hash": "sha256-u5EtS666YDSlWtVhlQXd9ivxkFD1IWDcKH6u2IiVZgo="
   },
   {
     "pname": "System.AppContext",
@@ -1094,6 +1114,11 @@
     "version": "6.0.0",
     "hash": "sha256-uPetUFZyHfxjScu5x4agjk9pIhbCkt5rG4Axj25npcQ="
   },
+  {
+    "pname": "System.CodeDom",
+    "version": "9.0.4",
+    "hash": "sha256-X8IDHw/ssp0vgPSnyM/tmDTb3poH6GLe+gZ4MR9qfho="
+  },
   {
     "pname": "System.Collections",
     "version": "4.0.11",
@@ -1414,6 +1439,11 @@
     "version": "4.0.1",
     "hash": "sha256-TV1F3KYFipPmPnWFjX6hOZQNFsG2m729EdgPSFzqY0Q="
   },
+  {
+    "pname": "System.Management",
+    "version": "9.0.4",
+    "hash": "sha256-+sW/NQELaBGjUfzndaNLPHKKQVdI1yOJMaqF4tV2SVY="
+  },
   {
     "pname": "System.Memory",
     "version": "4.5.3",
@@ -1899,6 +1929,11 @@
     "version": "4.0.1",
     "hash": "sha256-5lU6zt1O9JDSPr2KAHw4BYgysHnt0yyZrMNa5IIjxZY="
   },
+  {
+    "pname": "System.ValueTuple",
+    "version": "4.5.0",
+    "hash": "sha256-niH6l2fU52vAzuBlwdQMw0OEoRS/7E1w5smBFoqSaAI="
+  },
   {
     "pname": "System.Windows.Extensions",
     "version": "6.0.0",
@@ -1949,6 +1984,11 @@
     "version": "4.0.1",
     "hash": "sha256-bK9AfAYrdSipdRbmo8Rk7394ku92UFNe2TEQF5+k/lA="
   },
+  {
+    "pname": "Terminal.Gui",
+    "version": "1.19.0",
+    "hash": "sha256-1JIu78fv4AKRq8VbSASoVH4kJGyeixuoOr7ghxosDw8="
+  },
   {
     "pname": "VueCliMiddleware",
     "version": "6.0.0",
diff --git a/pkgs/by-name/sm/smtp4dev/package.nix b/pkgs/by-name/sm/smtp4dev/package.nix
index 56b5bdcede9c..fae45b8cb86d 100644
--- a/pkgs/by-name/sm/smtp4dev/package.nix
+++ b/pkgs/by-name/sm/smtp4dev/package.nix
@@ -11,13 +11,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "smtp4dev";
-  version = "3.10.3";
+  version = "3.11.0";
 
   src = fetchFromGitHub {
     owner = "rnwood";
     repo = "smtp4dev";
     tag = finalAttrs.version;
-    hash = "sha256-bbo4kke0deZQoD08dbUKsLUhjg/z7TaIr5qmU4SETNg=";
+    hash = "sha256-+6UIfttIjBbsxptc1uI7K8golGwl+Fw6f5kCl89NPDA=";
   };
 
   patches = [ ./smtp4dev-npm-packages.patch ];
@@ -33,7 +33,7 @@ buildDotnetModule (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src patches;
-    hash = "sha256-c0/6kbMv5CmLxS0S/p3+oZvZsuHP9gt4X43uvGQFjTw=";
+    hash = "sha256-+rKqiGiIQAYCY/3z1m9cQI0WgtdX8UTr70v7nTtgkt0=";
     postPatch = "cd ${finalAttrs.npmRoot}";
   };
 
