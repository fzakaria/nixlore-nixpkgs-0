From: "eina" <eina@eina.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keepassxc: native-messaging-hosts for tor browser
Date: Tue, 13 Jan 2026 17:43:06 +0000
Message-ID: <479758.patch.17e59ce9fc90@nixpkgs.nixlore.dev>
In-Reply-To: <479758@nixpkgs.nixlore.dev>
References: <479758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479758/commits/17e59ce9fc90873c2cad28b4428aba008d0d10de
X-GitHub-Login: encarbassotnopot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keepassxc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
index 7e839cfc5d01..eb70549083ca 100644
--- a/pkgs/by-name/ke/keepassxc/package.nix
+++ b/pkgs/by-name/ke/keepassxc/package.nix
@@ -134,6 +134,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.optionalString withKeePassBrowser ''
       mkdir -p "$out/lib/mozilla/native-messaging-hosts"
       substituteAll "${./firefox-native-messaging-host.json}" "$out/lib/mozilla/native-messaging-hosts/org.keepassxc.keepassxc_browser.json"
+      mkdir -p "$out/share/tor-browser/TorBrowser/Data/Browser/.mozilla/native-messaging-hosts"
+      substituteAll "${./firefox-native-messaging-host.json}" "$out/share/tor-browser/TorBrowser/Data/Browser/.mozilla/native-messaging-hosts/org.keepassxc.keepassxc_browser.json"
     '')
   ];
 
