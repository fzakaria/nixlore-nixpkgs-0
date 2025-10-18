From: "Yiheng He" <yiheng.he@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ankiAddons.fsrs-helper: init at 24.06.3
Date: Sat, 18 Oct 2025 23:04:00 +0000
Message-ID: <453357.patch.4c38f3aa2544@nixpkgs.nixlore.dev>
In-Reply-To: <453357@nixpkgs.nixlore.dev>
References: <453357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453357/commits/4c38f3aa2544e5e736f0befafea3b61e06c9264b
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/addons/default.nix       |  2 ++
 .../an/anki/addons/fsrs-helper/default.nix    | 24 +++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/an/anki/addons/fsrs-helper/default.nix

diff --git a/pkgs/by-name/an/anki/addons/default.nix b/pkgs/by-name/an/anki/addons/default.nix
index d0ca4190fc44..4de99f9d24a7 100644
--- a/pkgs/by-name/an/anki/addons/default.nix
+++ b/pkgs/by-name/an/anki/addons/default.nix
@@ -8,6 +8,8 @@
 
   anki-quizlet-importer-extended = callPackage ./anki-quizlet-importer-extended { };
 
+  fsrs-helper = callPackage ./fsrs-helper { };
+
   local-audio-yomichan = callPackage ./local-audio-yomichan { };
 
   passfail2 = callPackage ./passfail2 { };
diff --git a/pkgs/by-name/an/anki/addons/fsrs-helper/default.nix b/pkgs/by-name/an/anki/addons/fsrs-helper/default.nix
new file mode 100644
index 000000000000..e3f02ad139fd
--- /dev/null
+++ b/pkgs/by-name/an/anki/addons/fsrs-helper/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  anki-utils,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+anki-utils.buildAnkiAddon (finalAttrs: {
+  pname = "fsrs-helper";
+  version = "24.06.3";
+  src = fetchFromGitHub {
+    owner = "open-spaced-repetition";
+    repo = "fsrs4anki-helper";
+    tag = finalAttrs.version;
+    hash = "sha256-QoCk+Ppao9oYCJvRleKPmBUivdx9O7oN+HfKbu79CBQ=";
+  };
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    description = "Anki add-on that supports Postpone & Advance & Load Balance & Easy Days & Disperse Siblings & Flatten";
+    homepage = "https://github.com/open-spaced-repetition/fsrs4anki-helper";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hey2022 ];
+  };
+})
