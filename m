From: "Vo Van Nghia" <git@vnghia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] keepassxc: add support for chromium native messaging
Date: Sat, 31 Oct 2026 03:21:29 +0000
Message-ID: <581250.patch.8302de69a218@nixpkgs.nixlore.dev>
In-Reply-To: <581250@nixpkgs.nixlore.dev>
References: <581250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581250/commits/8302de69a218da53d8f87ab5b4f9b65085f23f55
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9efee20eac1376717fb4a0300961369d6010c0bb)
---
 .../ke/keepassxc/chromium-native-messaging-host.json  | 11 +++++++++++
 pkgs/by-name/ke/keepassxc/package.nix                 |  4 ++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/by-name/ke/keepassxc/chromium-native-messaging-host.json

diff --git a/pkgs/by-name/ke/keepassxc/chromium-native-messaging-host.json b/pkgs/by-name/ke/keepassxc/chromium-native-messaging-host.json
new file mode 100644
index 000000000000..34fca93f94eb
--- /dev/null
+++ b/pkgs/by-name/ke/keepassxc/chromium-native-messaging-host.json
@@ -0,0 +1,11 @@
+{
+    "name": "org.keepassxc.keepassxc_browser",
+    "description": "KeePassXC integration with native messaging support",
+    "path": "@out@/bin/keepassxc-proxy",
+    "type": "stdio",
+    "allowed_extensions": [
+        "chrome-extension://iopaggbpplllidnfmcghoonnokmjoicf/",
+        "chrome-extension://oboonakemofpalcgghocfoadofidjkkk/",
+        "chrome-extension://pdffhmdngciaglkoonimfcmckehcpafo/"
+    ]
+}
diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
index 682337647b57..eb4c35ff9cbe 100644
--- a/pkgs/by-name/ke/keepassxc/package.nix
+++ b/pkgs/by-name/ke/keepassxc/package.nix
@@ -144,9 +144,13 @@ stdenv.mkDerivation (finalAttrs: {
     '')
 
     # See https://github.com/keepassxreboot/keepassxc/blob/cd7a53abbbb81e468efb33eb56eefc12739969b8/src/browser/NativeMessageInstaller.cpp#L317
+    # See https://github.com/keepassxreboot/keepassxc/blob/cd7a53abbbb81e468efb33eb56eefc12739969b8/utils/keepassxc-snap-helper.sh#L48-L58
     (lib.optionalString withKeePassBrowser ''
       mkdir -p "$out/lib/mozilla/native-messaging-hosts"
       substituteAll "${./firefox-native-messaging-host.json}" "$out/lib/mozilla/native-messaging-hosts/org.keepassxc.keepassxc_browser.json"
+
+      mkdir -p "$out/etc/chromium/native-messaging-hosts"
+      substituteAll "${./chromium-native-messaging-host.json}" "$out/etc/chromium/native-messaging-hosts/org.keepassxc.keepassxc_browser.json"
     '')
   ];
 
