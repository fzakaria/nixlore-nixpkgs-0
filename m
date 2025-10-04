From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fetchFromBitbucket: modify tests for `fetchgit` backend
Date: Sat, 04 Oct 2025 20:36:21 +0000
Message-ID: <448621.patch.8be08585b9ad@nixpkgs.nixlore.dev>
In-Reply-To: <448621@nixpkgs.nixlore.dev>
References: <448621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448621/commits/8be08585b9adcea9317983d2dbed70e4b47dda6a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchbitbucket/tests.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchbitbucket/tests.nix b/pkgs/build-support/fetchbitbucket/tests.nix
index 4e9b97b7e709..e0d8f9b474f2 100644
--- a/pkgs/build-support/fetchbitbucket/tests.nix
+++ b/pkgs/build-support/fetchbitbucket/tests.nix
@@ -4,15 +4,24 @@
     name = "withWhitespace";
     owner = "tetov";
     repo = "fetchbitbucket_tester";
-    rev = "tag%20with%20encoded%20spaces";
+    tag = "tag%20with%20encoded%20spaces";
     sha256 = "sha256-Nf1Cvbx7Sbab8EeSSBU5baLBiuFYiQtITED+f4tfjC0=";
   };
 
+  withEncodedWhitespaceGit = testers.invalidateFetcherByDrvHash fetchFromBitbucket {
+    name = "withWhitespaceGit";
+    owner = "tetov";
+    repo = "fetchbitbucket_tester";
+    tag = "tag%20with%20encoded%20spaces";
+    sha256 = "sha256-Nf1Cvbx7Sbab8EeSSBU5baLBiuFYiQtITED+f4tfjC0=";
+    forceFetchGit = true;
+  };
+
   withoutWhitespace = testers.invalidateFetcherByDrvHash fetchFromBitbucket {
     name = "withoutWhitespace";
     owner = "tetov";
     repo = "fetchbitbucket_tester";
-    rev = "main";
+    rev = "6b611eb75c7b3bf04b510dfc1268284039d55542";
     sha256 = "sha256-eTd773gE1z4+Fl2YPBbbsrADD4Dr7sFGoOWgphXUhtE=";
   };
 }
