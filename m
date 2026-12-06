From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libressl_4_3: drop
Date: Sun, 06 Dec 2026 19:00:27 +0000
Message-ID: <598416.patch.c957eb421cf3@nixpkgs.nixlore.dev>
In-Reply-To: <598416@nixpkgs.nixlore.dev>
References: <598416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598416/commits/c957eb421cf3839a10423327ab2c840590c468b3
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libressl/default.nix | 29 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 pkgs/top-level/all-packages.nix      |  1 -
 3 files changed, 1 insertion(+), 30 deletions(-)

diff --git a/pkgs/by-name/li/libressl/default.nix b/pkgs/by-name/li/libressl/default.nix
index d4167db076dc..f7aeac26bdc4 100644
--- a/pkgs/by-name/li/libressl/default.nix
+++ b/pkgs/by-name/li/libressl/default.nix
@@ -168,35 +168,6 @@ let
     };
 in
 {
-  # 4.3 was released April 2026 and will become unsupported on May 19, 2027,
-  # one year after the release of OpenBSD 7.9.
-  libressl_4_3 = generic {
-    version = "4.3.5";
-    hash = "sha256-YtNJePX3jbxjnjqOvZycqsRfCWXgPG+zKJaEXF5n37c=";
-    patches = [
-      # Back-apply a security patch from v4.4.1.
-      #
-      # https://tracker.security.nixos.org/suggestions/by-id/62597
-      # https://www.vulncheck.com/advisories/libressl-ocspcheck-through-4.4.0-cleartext-transmission-of-ocsp-requests-via-url2host
-      # https://github.com/NixOS/nixpkgs/issues/580855
-      #
-      # This is a slightly awkward patch because of the way libressl is built:
-      # we're taking a patch from the upstream repository and adapting it to
-      # fix the layout of the OpenBSD distribution tarball.
-      (fetchpatch2 {
-        url = "https://github.com/openbsd/src/commit/0f7039667044d1cd252cc72134e499186da4da25.patch";
-        hash = "sha256-nWYL3eCxeriljchfeCjky0fjNu5tx8rHbx2qrbPqiWU=";
-
-        # Rearrange the patch to match the source layout.
-        stripLen = 2;
-        extraPrefix = "apps/";
-
-        # Strip the CVS metadata changes, as these don't cleanly back-apply.
-        hunks = [ "x1" ];
-      })
-    ];
-  };
-
   # 4.4 was released October 2026 and will become unsupported on October 20,
   # 2027, one year after the release of OpenBSD 8.0.
   libressl_4_4 = generic {
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e15e7b992508..c578c83c6e6e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1563,6 +1563,7 @@ mapAliases {
   libreoffice-still = warnAlias "LibreOffice upstream has changed the versioning, please use `libreoffice-stable` or just `libreoffice`" libreoffice-stable; # Added 2026-08-11
   ###
   libressl_4_2 = throw "LibreSSL 4.2 is end of life as of 2026-10-22, update to a newer version.";
+  libressl_4_3 = throw "'libressl_4_3' has been removed as it has been supersceded, please update to a newer version"; # Added 2026-12-06
   librest_1_0 = warnAlias "'librest_1_0' has been renamed to/replaced by 'librest'" librest; # Added 2026-05-30
   librewolf-wayland = throw "'librewolf-wayland' has been renamed to/replaced by 'librewolf'"; # Converted to throw 2025-10-27
   librtlsdr = throw "'librtlsdr' has been renamed to/replaced by 'rtl-sdr'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab5e53bccd63..c29c20e68959 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5869,7 +5869,6 @@ with pkgs;
 
   inherit (callPackages ../by-name/li/libressl { })
     # When you remove a version here, add a notice in aliases.nix.
-    libressl_4_3
     libressl_4_4
     ;
 
