From: "bahrom04" <magdiyevbahrom@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hunspellDict.uz_UZ: init at 0.1.0
Date: Thu, 25 Sep 2025 13:37:44 +0000
Message-ID: <446038.patch.a0c6dcede70b@nixpkgs.nixlore.dev>
In-Reply-To: <446038@nixpkgs.nixlore.dev>
References: <446038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446038/commits/a0c6dcede70b5247baa32bebf7a1f323d8f47d8f
X-GitHub-Login: bahrom04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

choer: Update pkgs/by-name/hu/hunspell/dictionaries.nix
Co-Authored-By: Gaétan Lepage <gaetan@glepage.com>
---
 pkgs/by-name/hu/hunspell/dictionaries.nix | 27 +++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
index 63c24cabe9bb..487ebe3ec86c 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries.nix
@@ -821,6 +821,33 @@ rec {
     };
   };
 
+  # UZBEK
+  uz_UZ = uz-uz;
+  uz-uz = mkDict rec {
+    pname = "hunspell-dict-uz-uz";
+    version = "0.1.0";
+
+    src = fetchFromGitHub {
+      owner = "uzbek-net";
+      repo = "uz-hunspell";
+      tag = version;
+      hash = "sha256-EUYhnUWUy45AYGH+HoxaFFCBVnotsIm4GlpMBgnHxdo=";
+    };
+
+    shortName = "uz-uz";
+    dictFileName = "uz_UZ";
+    readmeFile = "README.md";
+
+    meta = {
+      description = "Hunspell dictionary for Uzbek";
+      homepage = "https://github.com/uzbek-net/uz-hunspell";
+      license = with lib.licenses; [
+        gpl3Plus
+      ];
+      teams = [ lib.teams.uzinfocom ];
+    };
+  };
+
   # RUSSIAN
 
   ru_RU = ru-ru;
