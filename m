From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] session-desktop: darwin crash
Date: Tue, 03 Nov 2026 17:13:46 +0000
Message-ID: <582753.patch.fc02d16f16b2@nixpkgs.nixlore.dev>
In-Reply-To: <582753@nixpkgs.nixlore.dev>
References: <582753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582753/commits/fc02d16f16b25d8b53bc1b5baa4f160016780ffc
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../session-desktop/libsession-darwin-crash.patch   | 13 +++++++++++++
 pkgs/by-name/se/session-desktop/package.nix         |  7 +++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/by-name/se/session-desktop/libsession-darwin-crash.patch

diff --git a/pkgs/by-name/se/session-desktop/libsession-darwin-crash.patch b/pkgs/by-name/se/session-desktop/libsession-darwin-crash.patch
new file mode 100644
index 000000000000..27e05e7ebde9
--- /dev/null
+++ b/pkgs/by-name/se/session-desktop/libsession-darwin-crash.patch
@@ -0,0 +1,13 @@
+diff --git a/src/convo_info_volatile_config.cpp b/src/convo_info_volatile_config.cpp
+index 570b315..680e936 100644
+--- a/src/convo_info_volatile_config.cpp
++++ b/src/convo_info_volatile_config.cpp
+@@ -58,7 +58,7 @@ struct toJs_impl<convo::one_to_one> {
+         obj["pubkeyHex"] = toJs(env, info_1o1.session_id);
+         addBaseValues(env, obj, info_1o1);
+
+-        if (info_1o1.pro_revocation_tag->empty() ||
++        if (!info_1o1.pro_revocation_tag ||
+             !info_1o1.pro_expiry_at.time_since_epoch().count()) {
+             obj["proRevocationTagB64"] = env.Null();
+             obj["proExpiryTsMs"] = env.Null();
\ No newline at end of file
diff --git a/pkgs/by-name/se/session-desktop/package.nix b/pkgs/by-name/se/session-desktop/package.nix
index fd7797fa26d7..3fb9880b1041 100644
--- a/pkgs/by-name/se/session-desktop/package.nix
+++ b/pkgs/by-name/se/session-desktop/package.nix
@@ -33,6 +33,13 @@ let
       hash = "sha256-jM070usyclJp59E/AIRu7IYGjIEFPJXCcL9SeYPwLgI=";
     };
 
+    patches = [
+      # On darwin `libcxxhardeningfast` turns dereferencing an std::optional without checking its value into a SIGTRAP
+      # This results in the app crashing when trying to send a message.
+      # https://github.com/NixOS/nixpkgs/blob/b1d9a62b561edeb70393d75fdcb7978f07e4ae61/doc/stdenv/stdenv.chapter.md#libcxxhardeningfast-libcxxhardeningfast
+      ./libsession-darwin-crash.patch
+    ];
+
     env.LIBSESSION_RUNTIME_VERSION = electron.version;
 
     nativeBuildInputs = [
