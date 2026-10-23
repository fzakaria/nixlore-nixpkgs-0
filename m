From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syrics: drop
Date: Fri, 23 Oct 2026 09:31:58 +0000
Message-ID: <577732.patch.a6c66248fc15@nixpkgs.nixlore.dev>
In-Reply-To: <577732@nixpkgs.nixlore.dev>
References: <577732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577732/commits/a6c66248fc15e6a6ab16f24bdb17555075931261
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syrics/package.nix | 42 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/by-name/sy/syrics/package.nix

diff --git a/pkgs/by-name/sy/syrics/package.nix b/pkgs/by-name/sy/syrics/package.nix
deleted file mode 100644
index 8094303ab66e..000000000000
--- a/pkgs/by-name/sy/syrics/package.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  python3,
-  fetchFromGitHub,
-}:
-
-python3.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "syrics";
-  version = "0.1.2.5";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "akashrchandran";
-    repo = "syrics";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-VV/IZg30GatCGRoKnSro83ZtitnHg4+UEnXajVR7o/A=";
-  };
-
-  build-system = [
-    python3.pkgs.setuptools
-    python3.pkgs.wheel
-  ];
-
-  dependencies = with python3.pkgs; [
-    requests
-    spotipy
-    tinytag
-    tqdm
-  ];
-
-  pythonImportsCheck = [
-    "syrics"
-  ];
-
-  meta = {
-    description = "Command line tool to fetch lyrics from spotify and save it to lrc file";
-    homepage = "https://github.com/akashrchandran/syrics/";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ yogansh ];
-    mainProgram = "syrics";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 00bc6b45c62e..99567070d29b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2576,6 +2576,7 @@ mapAliases {
   syncthingtray-qt6 = throw "'syncthingtray-qt6' has been renamed to/replaced by 'syncthingtray'"; # Converted to throw 2025-10-27
   syndicate_utils = throw "'syndicate_utils' has been removed due to a hostile upstream moving tags and breaking src FODs"; # Added 2025-09-01
   synth = throw "'synth' has been removed because it is unmaintained"; # Added 2025-11-15
+  syrics = throw "'syrics' has been removed because it has been archived upstream 2026-02-22. Upstream suggests librelyrics as a replacement, which is not yet packaged in nixpkgs."; # Added 2026-10-23
   system = warnAlias "'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'" stdenv.hostPlatform.system; # Converted to warning 2025-10-28
   t1lib = throw "'t1lib' has been removed as it was broken and unmaintained upstream."; # Added 2025-06-11
   tabnine = throw "'tabnine' has been removed as its source is unavailable"; # Added 2026-10-03
