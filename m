From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] fetchFromBitbucket: modify tests for `fetchgit` backend
Date: Tue, 07 Oct 2025 17:44:02 +0000
Message-ID: <449581.patch.7568b9b03779@nixpkgs.nixlore.dev>
In-Reply-To: <449581@nixpkgs.nixlore.dev>
References: <449581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449581/commits/7568b9b03779088027391d2ed92d16804f8e1d5f
X-GitHub-Login: Sander-Mirck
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
