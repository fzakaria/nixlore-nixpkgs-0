From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.more-overview-stats: init at 2.1-unstable-2025-02-17
Date: Thu, 14 May 2026 03:58:33 +0000
Message-ID: <519997.patch.72fa2d9c1170@nixpkgs.nixlore.dev>
In-Reply-To: <519997@nixpkgs.nixlore.dev>
References: <519997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519997/commits/72fa2d9c11706d9f4e84d46de8aeef19342e0453
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/an/anki/addons/default.nix       |  2 ++
 .../addons/more-overview-stats/default.nix    | 23 +++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/an/anki/addons/more-overview-stats/default.nix

diff --git a/pkgs/by-name/an/anki/addons/default.nix b/pkgs/by-name/an/anki/addons/default.nix
index 7aadfabde19d..d103ad4d0304 100644
--- a/pkgs/by-name/an/anki/addons/default.nix
+++ b/pkgs/by-name/an/anki/addons/default.nix
@@ -16,6 +16,8 @@
 
   local-audio-yomichan = callPackage ./local-audio-yomichan { };
 
+  more-overview-stats = callPackage ./more-overview-stats { };
+
   passfail2 = callPackage ./passfail2 { };
 
   puppy-reinforcement = callPackage ./puppy-reinforcement { };
diff --git a/pkgs/by-name/an/anki/addons/more-overview-stats/default.nix b/pkgs/by-name/an/anki/addons/more-overview-stats/default.nix
new file mode 100644
index 000000000000..2097be9e6a94
--- /dev/null
+++ b/pkgs/by-name/an/anki/addons/more-overview-stats/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  anki-utils,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+anki-utils.buildAnkiAddon (finalAttrs: {
+  pname = "more-overview-stats";
+  version = "2.1-unstable-2025-02-17";
+  src = fetchFromGitHub {
+    owner = "patrick-mahnkopf";
+    repo = "Anki_More_Overview_Stats";
+    rev = "239dccd68e2cc9e845b78947f6426b47a05582ea";
+    hash = "sha256-I5FjE7h2CaHzUuPFSK8DA91CJB+ngBs8ZF1UJo9gdNM=";
+  };
+  passthru.updateScript = unstableGitUpdater { };
+  meta = {
+    description = "Extending Anki's default overview screen with more statistics";
+    homepage = "https://github.com/patrick-mahnkopf/Anki_More_Overview_Stats";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+})
