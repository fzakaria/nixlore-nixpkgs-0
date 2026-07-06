From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hunspellDictionaries.ru-ru-mozilla: init at 0-unstable-2026-05-30
Date: Mon, 06 Jul 2026 16:24:05 +0000
Message-ID: <539007.patch.52aefdcc74cb@nixpkgs.nixlore.dev>
In-Reply-To: <539007@nixpkgs.nixlore.dev>
References: <539007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539007/commits/52aefdcc74cb6ac7a1c5ba080cc93fb825152d07
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one is significantly better than the old LibreOffice version.
---
 pkgs/by-name/hu/hunspell/dictionaries.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
index 1fa3ea9a7839..94eee9bece0f 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries.nix
@@ -866,6 +866,28 @@ rec {
     ];
   };
 
+  ru_RU-mozilla = ru-ru-mozilla;
+  ru-ru-mozilla = mkDict {
+    pname = "hunspell-dict-ru-ru-mozilla";
+    version = "0-unstable-2026-05-30";
+
+    src = fetchFromGitHub {
+      owner = "Goudron";
+      repo = "ru-spelling-dictionary";
+      rev = "43cc600462d8681bc6e92d1afb29874e2902ea9b";
+      hash = "sha256-EN/f5lbpBiyItEFcHTJbuwuJF3rghkB1f5T9G0a2tdk=";
+    };
+
+    dictFileName = "ru_RU";
+    readmeFile = "README.md";
+
+    meta = {
+      description = "Hunspell dictionary for Russian, updated version as used in Mozilla products";
+      homepage = "https://github.com/Goudron/ru-spelling-dictionary";
+      license = [ lib.licenses.mpl20 ];
+    };
+  };
+
   # CZECH
 
   cs_CZ = cs-cz;
