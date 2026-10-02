From: "jyr" <jyr3045487561@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zotero: fix removal of Firefox actors
Date: Fri, 02 Oct 2026 09:57:14 +0000
Message-ID: <569383.patch.3ef9d3245b94@nixpkgs.nixlore.dev>
In-Reply-To: <569383@nixpkgs.nixlore.dev>
References: <569383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569383/commits/3ef9d3245b946892d595f7e1e686a96e49e5d30f
X-GitHub-Login: Avandar2024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../zo/zotero/fix-actor-registry.patch        | 21 +++++++++++++++++++
 pkgs/by-name/zo/zotero/package.nix            |  1 +
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/zo/zotero/fix-actor-registry.patch

diff --git a/pkgs/by-name/zo/zotero/fix-actor-registry.patch b/pkgs/by-name/zo/zotero/fix-actor-registry.patch
new file mode 100644
index 000000000000..7842da7b7262
--- /dev/null
+++ b/pkgs/by-name/zo/zotero/fix-actor-registry.patch
@@ -0,0 +1,21 @@
+--- a/app/scripts/fetch_xulrunner
++++ b/app/scripts/fetch_xulrunner
+@@ -204,9 +204,9 @@
+-	remove_between 'AboutTranslations: \{' '^  },' $file
+-	remove_between 'CookieBanner: \{' '^  },' $file
+-	remove_between 'PictureInPictureLauncher: \{' '^  },' $file
+-	remove_between 'PictureInPictureToggle: \{' '^  },' $file
+-	remove_between 'PictureInPicture: \{' '^  },' $file
+-	remove_between 'Thumbnails: \{' '^  },' $file
+-	remove_between 'Translations: \{' '^  },' $file
+-	remove_between 'TranslationsEngine: \{' '^  },' $file
+-	remove_between 'AudioPlayback: \{' '^  },' $file
++	remove_between 'AboutTranslations[[:space:]]*(:|=)[[:space:]]*\{' '^[[:space:]]*}(,|;)$' $file
++	remove_between 'CookieBanner[[:space:]]*(:|=)[[:space:]]*\{' '^[[:space:]]*}(,|;)$' $file
++	remove_between 'PictureInPictureLauncher[[:space:]]*(:|=)[[:space:]]*\{' '^[[:space:]]*}(,|;)$' $file
++	remove_between 'PictureInPictureToggle[[:space:]]*(:|=)[[:space:]]*\{' '^[[:space:]]*}(,|;)$' $file
++	remove_between 'PictureInPicture[[:space:]]*(:|=)[[:space:]]*\{' '^[[:space:]]*}(,|;)$' $file
++	remove_between 'Thumbnails[[:space:]]*(:|=)[[:space:]]*\{' '^[[:space:]]*}(,|;)$' $file
++	remove_between 'Translations[[:space:]]*(:|=)[[:space:]]*\{' '^[[:space:]]*}(,|;)$' $file
++	remove_between 'TranslationsEngine[[:space:]]*(:|=)[[:space:]]*\{' '^[[:space:]]*}(,|;)$' $file
++	remove_between 'AudioPlayback[[:space:]]*(:|=)[[:space:]]*\{' '^[[:space:]]*}(,|;)$' $file
diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
index 696b04885d58..dc91878a0a30 100644
--- a/pkgs/by-name/zo/zotero/package.nix
+++ b/pkgs/by-name/zo/zotero/package.nix
@@ -200,6 +200,7 @@ buildNpmPackage (finalAttrs: {
     ./js-build-fixes.patch
     ./avoid-xulrunner-fetch.patch
     ./build-fixes.patch
+    ./fix-actor-registry.patch
   ];
 
   postPatch = ''
