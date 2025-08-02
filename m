From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.ankimon: init at 1.288
Date: Sat, 02 Aug 2025 03:49:40 +0000
Message-ID: <430281.patch.12dca7ac030e@nixpkgs.nixlore.dev>
In-Reply-To: <430281@nixpkgs.nixlore.dev>
References: <430281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430281/commits/12dca7ac030e9ca015e88ad76452f7a6eb54a0f0
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/games/anki/addons/ankimon/default.nix | 29 ++++++++++++++++++++++
 pkgs/games/anki/addons/default.nix         |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/games/anki/addons/ankimon/default.nix

diff --git a/pkgs/games/anki/addons/ankimon/default.nix b/pkgs/games/anki/addons/ankimon/default.nix
new file mode 100644
index 000000000000..bcbc625b736b
--- /dev/null
+++ b/pkgs/games/anki/addons/ankimon/default.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  anki-utils,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+anki-utils.buildAnkiAddon (finalAttrs: {
+  pname = "ankimon";
+  version = "1.288";
+  src = fetchFromGitHub {
+    owner = "Unlucky-Life";
+    repo = "ankimon";
+    tag = finalAttrs.version;
+    hash = "sha256-PPTmZpxeBv0zb8wbxLEozDdRJG+eYjMqGyx8y5na1MQ=";
+  };
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    description = "Anki plugin to gamify your learning experience with Pokemon";
+    homepage = "https://ankiweb.net/shared/info/1908235722";
+    downloadPage = "https://github.com/Unlucky-Life/ankimon";
+    changelog = "https://github.com/Unlucky-Life/ankimon/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    # no use in having hydra deal with a ~500MB file
+    # when it essentially is just downloading and copying
+    # files
+    hydraPlatforms = [ ];
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+})
diff --git a/pkgs/games/anki/addons/default.nix b/pkgs/games/anki/addons/default.nix
index d602b1ea877e..ab7af876988d 100644
--- a/pkgs/games/anki/addons/default.nix
+++ b/pkgs/games/anki/addons/default.nix
@@ -6,6 +6,8 @@
 
   anki-connect = callPackage ./anki-connect { };
 
+  ankimon = callPackage ./ankimon { };
+
   local-audio-yomichan = callPackage ./local-audio-yomichan { };
 
   passfail2 = callPackage ./passfail2 { };
