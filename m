From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.telethon: exclude async test patch on 1.42.0
Date: Thu, 05 Mar 2026 19:16:41 +0000
Message-ID: <496970.patch.542f2196e153@nixpkgs.nixlore.dev>
In-Reply-To: <496970@nixpkgs.nixlore.dev>
References: <496970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496970/commits/542f2196e1534c8441789f11e95ef30557658840
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d167920c3ef8c54548b76283536d641427eecb7a)
---
 .../python-modules/telethon/default.nix       | 31 ++++++++++---------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/telethon/default.nix b/pkgs/development/python-modules/telethon/default.nix
index 56e716ababde..129e6c92e68a 100644
--- a/pkgs/development/python-modules/telethon/default.nix
+++ b/pkgs/development/python-modules/telethon/default.nix
@@ -24,21 +24,22 @@ buildPythonPackage rec {
     hash = "sha256-NMHJkSTGR3/tck0k97EfVN9f85PAWst+EZ6G7Tgrt5s=";
   };
 
-  patches = [
-    # https://github.com/LonamiWebs/Telethon/pull/4670
-    (fetchpatch {
-      url = "https://github.com/LonamiWebs/Telethon/commit/8e2a46568ef9193f5887aea1abf919ac4ca6d31e.patch";
-      name = "fix_async_test.patch";
-      hash = "sha256-oVpLnO4OxNam/mq945OskVEHkbS5TDSUXk/0xPHVv3I=";
-    })
-  ]
-  ++ lib.optionals (lib.versionOlder version "1.40.1") [
-    (fetchpatch {
-      url = "https://github.com/LonamiWebs/Telethon/commit/ae9c798e2c3648ff40dee1b3f371f5d66851642e.patch";
-      name = "fix_test_messages_test.patch";
-      hash = "sha256-8SJm8EE6w7zRQxt1NuTX6KP1MTYPiYO/maJ5tOA2I9w=";
-    })
-  ];
+  patches =
+    lib.optionals (lib.versionOlder version "1.42.0") [
+      # https://github.com/LonamiWebs/Telethon/pull/4670
+      (fetchpatch {
+        url = "https://github.com/LonamiWebs/Telethon/commit/8e2a46568ef9193f5887aea1abf919ac4ca6d31e.patch";
+        name = "fix_async_test.patch";
+        hash = "sha256-oVpLnO4OxNam/mq945OskVEHkbS5TDSUXk/0xPHVv3I=";
+      })
+    ]
+    ++ lib.optionals (lib.versionOlder version "1.40.1") [
+      (fetchpatch {
+        url = "https://github.com/LonamiWebs/Telethon/commit/ae9c798e2c3648ff40dee1b3f371f5d66851642e.patch";
+        name = "fix_test_messages_test.patch";
+        hash = "sha256-8SJm8EE6w7zRQxt1NuTX6KP1MTYPiYO/maJ5tOA2I9w=";
+      })
+    ];
 
   postPatch = ''
     substituteInPlace telethon/crypto/libssl.py --replace-fail \
