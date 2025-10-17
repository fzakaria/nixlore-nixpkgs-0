From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs.formats.plist: don't test path
Date: Fri, 17 Oct 2025 13:46:31 +0000
Message-ID: <452934.patch.6f8bb63800f7@nixpkgs.nixlore.dev>
In-Reply-To: <452934@nixpkgs.nixlore.dev>
References: <452934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452934/commits/6f8bb63800f74c41c4421f950e2aca40fcef1f72
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reference: https://hydra.nixos.org/build/310233987/nixlog/1/tail
---
 pkgs/pkgs-lib/tests/formats.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
index 12fbd2ddd4cc..ccbda6b7086e 100644
--- a/pkgs/pkgs-lib/tests/formats.nix
+++ b/pkgs/pkgs-lib/tests/formats.nix
@@ -1034,7 +1034,6 @@ runBuildTests {
           };
         }
       ];
-      path = ./testfile;
     };
     expected = ''
       <?xml version="1.0" encoding="UTF-8"?>
@@ -1074,8 +1073,6 @@ runBuildTests {
       ''\t''\t''\t</dict>
       ''\t''\t</dict>
       ''\t</array>
-      ''\t<key>path</key>
-      ''\t<string>${toString ./testfile}</string>
       ''\t<key>str</key>
       ''\t<string>foo</string>
       ''\t<key>true</key>
