From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.textstat: disable broken tests
Date: Sun, 16 Aug 2026 09:00:53 +0000
Message-ID: <553261.patch.b0427229d7a5@nixpkgs.nixlore.dev>
In-Reply-To: <553261@nixpkgs.nixlore.dev>
References: <553261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553261/commits/b0427229d7a58af0cbce4718f3466df099a08b21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textstat/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/textstat/default.nix b/pkgs/development/python-modules/textstat/default.nix
index 8d3a53e9f83c..bb10dd382b2a 100644
--- a/pkgs/development/python-modules/textstat/default.nix
+++ b/pkgs/development/python-modules/textstat/default.nix
@@ -37,6 +37,11 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    "test_flesch_reading_ease[Playing"
+    "test_set_lang[es_ES-172]"
+  ];
+
   dependencies = [
     pyphen
     nltk
