From: "Pui Yong Qing" <puiyongqing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] duplicati: 2.2.0.1 -> 2.2.0.3
Date: Thu, 05 Feb 2026 11:39:05 +0000
Message-ID: <487207.patch.a4c6381c5950@nixpkgs.nixlore.dev>
In-Reply-To: <487207@nixpkgs.nixlore.dev>
References: <487207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487207/commits/a4c6381c5950c3f2a93079ce4b38d5370881749f
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duplicati/deps.json           | 25 +++++++++------
 .../by-name/du/duplicati/fix-unit-tests.patch | 32 -------------------
 pkgs/by-name/du/duplicati/package.nix         | 16 ++++------
 3 files changed, 22 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/by-name/du/duplicati/fix-unit-tests.patch

diff --git a/pkgs/by-name/du/duplicati/deps.json b/pkgs/by-name/du/duplicati/deps.json
index fc51c94409bc..8fbcac2f99dc 100644
--- a/pkgs/by-name/du/duplicati/deps.json
+++ b/pkgs/by-name/du/duplicati/deps.json
@@ -149,6 +149,11 @@
     "version": "2.5.1",
     "hash": "sha256-ISDd8fS6/cIJIXBFDd7F3FQ0wzWkAo4r8dvycb8iT6c="
   },
+  {
+    "pname": "BouncyCastle.Cryptography",
+    "version": "2.6.2",
+    "hash": "sha256-Yjk2+x/RcVeccGOQOQcRKCiYzyx1mlFnhS5auCII+Ms="
+  },
   {
     "pname": "CoCoL",
     "version": "1.8.4",
@@ -1011,13 +1016,13 @@
   },
   {
     "pname": "SSH.NET",
-    "version": "2025.0.0",
-    "hash": "sha256-pcmHLjYymuxo8vtzKJUeHi4kJ8RfzeyMFl4cGyuiEhU="
+    "version": "2025.1.0",
+    "hash": "sha256-vtpvE5B+IxoMkq9CQMehoR5ZRtihaHQ4VyhmkkIjL98="
   },
   {
     "pname": "SshNet.Agent",
-    "version": "2024.2.0",
-    "hash": "sha256-pgyYBMnX8SpOT+NrHinAx2LDWliNEwHZndfUgO6q2Cs="
+    "version": "2024.2.0.1",
+    "hash": "sha256-uUoFNQkAEG8d16TkEKfiU3hgoIIIE62o9129BzWIbjA="
   },
   {
     "pname": "Stub.System.Data.SQLite.Core.NetStandard",
@@ -1511,13 +1516,13 @@
   },
   {
     "pname": "uplink.NET",
-    "version": "2.13.3484",
-    "hash": "sha256-YyZ0MQ0olVkCwoujLng+/wlQ3xEwAs7R9yYODoabimw="
+    "version": "2.14.3623",
+    "hash": "sha256-fsOlOkZceVTiJVo6p6CqYcXrUZqO/IaDpDcMBSHkcc0="
   },
   {
     "pname": "uplink.NET.Linux",
-    "version": "2.13.3484",
-    "hash": "sha256-WwzN4fagyy+KnGSylK06jn9t0xvR1mJOJpn1xwd7934="
+    "version": "2.14.3623",
+    "hash": "sha256-GIeD1Lip+MkRrHbOwwsbbKNZnlnxOiAhhVTyByY1O70="
   },
   {
     "pname": "uplink.NET.Mac",
@@ -1526,8 +1531,8 @@
   },
   {
     "pname": "uplink.NET.Win",
-    "version": "2.13.3484",
-    "hash": "sha256-dfRkYTFQrvtX/xvxPjwrbLPFjAPJIMN1ennUnqgvSC4="
+    "version": "2.14.3623",
+    "hash": "sha256-Rv5/hVXKrSOOCn9aHbaH6TmB9H2Xvq1kyJv5sQRygRo="
   },
   {
     "pname": "VaultSharp",
diff --git a/pkgs/by-name/du/duplicati/fix-unit-tests.patch b/pkgs/by-name/du/duplicati/fix-unit-tests.patch
deleted file mode 100644
index c39eaa5bbe76..000000000000
--- a/pkgs/by-name/du/duplicati/fix-unit-tests.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-diff --git a/Duplicati/UnitTest/Issue6504.cs b/Duplicati/UnitTest/Issue6504.cs
-index 1234567..abcdefg 100644
---- a/Duplicati/UnitTest/Issue6504.cs
-+++ b/Duplicati/UnitTest/Issue6504.cs
-@@ -93,7 +93,7 @@ namespace Duplicati.UnitTest;
- 
- 
-         // Force the error by making sure the duplicate blocks are from both dblock files
--        using (var db = SQLiteLoader.LoadConnection(DBFILE))
-+        using (var db = SQLiteLoader.LoadConnection(DBFILE, 0))
-         using (var cmd = db.CreateCommand())
-         {
-             cmd.CommandText = @"SELECT BlockId,VolumeID FROM DuplicateBlock";
-@@ -110,14 +110,14 @@ namespace Duplicati.UnitTest;
-                 var otherVolumeId = blocks.First(x => x.VolumeID != duplicateVolumeId && x.ID != blockToChange.BlockId).VolumeID;
- 
-                 cmd.CommandText = "UPDATE DuplicateBlock SET VolumeID=@VolumeID WHERE BlockID=@BlockID";
--                cmd.Parameters.AddWithValue("@VolumeID", otherVolumeId);
--                cmd.Parameters.AddWithValue("@BlockID", blockToChange.BlockId);
-+                ((System.Data.SQLite.SQLiteParameterCollection)cmd.Parameters).AddWithValue("@VolumeID", otherVolumeId);
-+                ((System.Data.SQLite.SQLiteParameterCollection)cmd.Parameters).AddWithValue("@BlockID", blockToChange.BlockId);
-                 cmd.ExecuteNonQuery();
-                 cmd.Parameters.Clear();
- 
-                 cmd.CommandText = "UPDATE Block SET VolumeID=@VolumeID WHERE ID=@BlockID";
--                cmd.Parameters.AddWithValue("@VolumeID", duplicateVolumeId);
--                cmd.Parameters.AddWithValue("@BlockID", blockToChange.BlockId);
-+                ((System.Data.SQLite.SQLiteParameterCollection)cmd.Parameters).AddWithValue("@VolumeID", duplicateVolumeId);
-+                ((System.Data.SQLite.SQLiteParameterCollection)cmd.Parameters).AddWithValue("@BlockID", blockToChange.BlockId);
-                 cmd.ExecuteNonQuery();
-             }
-         }
diff --git a/pkgs/by-name/du/duplicati/package.nix b/pkgs/by-name/du/duplicati/package.nix
index c67c7239ced2..b5cc06f8ff1b 100644
--- a/pkgs/by-name/du/duplicati/package.nix
+++ b/pkgs/by-name/du/duplicati/package.nix
@@ -14,9 +14,9 @@
 
 let
   # for update.sh easy to handle
-  ngclientVersion = "0.0.163";
-  ngclientRev = "2546891ad116cb0a7a8df1c2bcf8a11fc17d58a4";
-  ngclientHash = "sha256-MQOJHr3JBceO7qZRQvCcR4NNxpc77oRRjBQkmMv9RUA=";
+  ngclientVersion = "0.0.192";
+  ngclientRev = "5237ca55b42e58896da2919ad8a76c034517e98a";
+  ngclientHash = "sha256-06LMFg0kRmG4c5s60/+NU8gugkfgWAyTGoLo0+UHRUI=";
 
   # from Duplicati/Server/webroot/ngclient/package.json
   ngclient = buildNpmPackage {
@@ -30,7 +30,7 @@ let
       hash = ngclientHash;
     };
 
-    npmDepsHash = "sha256-HYKzf7JaoOYvYlVZgMZ0jvYHf96be6abTZNtefgy59Y=";
+    npmDepsHash = "sha256-i9lW+JDB2TZGfhW1fzrZA36qgkYeMmHbJkeEYxga2ko=";
 
     nativeBuildInputs = [ bun ];
 
@@ -58,20 +58,18 @@ let
 in
 buildDotnetModule rec {
   pname = "duplicati";
-  version = "2.2.0.1";
+  version = "2.2.0.3";
   channel = "stable";
-  buildDate = "2025-11-09";
+  buildDate = "2026-01-06";
 
   src = fetchFromGitHub {
     owner = "duplicati";
     repo = "duplicati";
     tag = "v${version}_${channel}_${buildDate}";
-    hash = "sha256-fARK2nAqE9aN2PQSC62yIcYr3e/kBT3BVTBxLwMqk24=";
+    hash = "sha256-p2hl1S/XsKsbAfWBAgvNMl6z5zGm/FBH3EYSqDvkKy8=";
     stripRoot = true;
   };
 
-  patches = [ ./fix-unit-tests.patch ];
-
   nugetDeps = ./deps.json;
 
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
