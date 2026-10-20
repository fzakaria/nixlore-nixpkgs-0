From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcre-cpp: drop
Date: Tue, 20 Oct 2026 14:40:44 +0000
Message-ID: <576432.patch.15265bfe4358@nixpkgs.nixlore.dev>
In-Reply-To: <576432@nixpkgs.nixlore.dev>
References: <576432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576432/commits/15265bfe43583bcd7fb3919cfe869682b0a4b7a5
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/top-level/aliases.nix      | 1 +
 pkgs/top-level/all-packages.nix | 3 ---
 pkgs/top-level/variants.nix     | 1 -
 3 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 09b0d7faf637..f0cc2ccdfc03 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2060,6 +2060,7 @@ mapAliases {
   pcmciaUtils = warnAlias "'pcmciaUtils' has been renamed to 'pcmciautils'" pcmciautils; # Added 2026-02-12
   pcp = throw "'pcp' has been removed because the upstream repo was archived and it hasn't been updated since 2021"; # Added 2025-09-23
   pcre16 = throw "'pcre16' has been removed because it is obsolete. Consider migrating to 'pcre2' instead."; # Added 2025-05-29
+  pcre-cpp = throw "'pcre-cpp' has been removed because it is obsolete. Consider migrating to 'pcre2' instead."; # Added 2026-10-20
   pcsctools = throw "'pcsctools' has been renamed to/replaced by 'pcsc-tools'"; # Converted to throw 2025-10-27
   pcsx2-bin = throw "pcsx2-bin has been removed as it only supported x86_64-darwin"; # Added 2026-06-26
   pdf2djvu = throw "pdf2djvu has been removed because it was broken and archived upstream"; # added 2025-12-06
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 698961cf1821..1128023ea7e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6302,9 +6302,6 @@ with pkgs;
     openssl_4_0
     ;
 
-  # pcre32 seems unused
-  pcre-cpp = pcre.override { variant = "cpp"; };
-
   inherit
     (callPackage ../development/libraries/physfs {
     })
diff --git a/pkgs/top-level/variants.nix b/pkgs/top-level/variants.nix
index 5652c62986a9..f8ec6b34991b 100644
--- a/pkgs/top-level/variants.nix
+++ b/pkgs/top-level/variants.nix
@@ -145,7 +145,6 @@ self: super: {
         // lib.optionalAttrs (with super'.stdenv.hostPlatform; isx86_64 && isLinux) {
           # causes shadowstack disablement
           pcre = super'.pcre.override { enableJit = false; };
-          pcre-cpp = super'.pcre-cpp.override { enableJit = false; };
         }
       )
     ]
