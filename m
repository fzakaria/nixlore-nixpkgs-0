From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: add libsecretSupport wrapper option
Date: Sat, 03 Oct 2026 08:53:20 +0000
Message-ID: <569714.patch.6edd2c19a58f@nixpkgs.nixlore.dev>
In-Reply-To: <569714@nixpkgs.nixlore.dev>
References: <569714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569714/commits/6edd2c19a58ff9f71f7258a741bab21473641f5b
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox's OSKeyStore selects Secret Service when libsecret-1.so.0 loads
and its symbols resolve. It does not check that a provider is available
or fall back to the profile's NSS store when service calls fail. This
affects payment-card secrets and their export during encrypted backup.

Keep libsecret off the wrapper by default. Users with a working Secret
Service provider can opt in through cfg.libsecretSupport or
programs.firefox.wrapperConfig.libsecretSupport. Existing OS key-store
secrets are not migrated between backends; previously saved card numbers
can become unreadable and need re-entry. Saved login storage is unchanged.
The option has no effect on Darwin, where Firefox uses Keychain.

The default derivation is unchanged. With the option enabled, libsecret
loads; a deliberately unavailable session bus confirms that service
failure does not fall back to NSS.
---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index a5cdba78de1a..2ff442ea08fc 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -25,6 +25,7 @@
   libdbusmenu-gtk3,
   libglvnd,
   libnotify,
+  libsecret,
   opensc,
   adwaita-icon-theme,
   pipewire,
@@ -104,6 +105,9 @@ let
       withJACK = browser.withJACK or false;
       # PCSC-Lite daemon (services.pcscd) also must be enabled for firefox to access smartcards
       withPCSC = cfg.smartcardSupport or false;
+      # Loading libsecret selects Secret Service without checking for a provider
+      # or migrating existing OS key-store secrets from the profile's NSS store.
+      withLibsecret = cfg.libsecretSupport or false;
 
       allNativeMessagingHosts = map lib.getBin (lib.unique nativeMessagingHosts);
 
@@ -121,6 +125,7 @@ let
             vulkan-loader
           ]
           ++ lib.optional (cfg.speechSynthesisSupport or true) speechd-minimal
+          ++ lib.optional withLibsecret libsecret
         )
         ++ lib.optional withPipewire pipewire
         ++ lib.optional withFFmpeg ffmpegPackage
