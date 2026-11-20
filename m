From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.sponsorblock: drop
Date: Fri, 20 Nov 2026 19:39:35 +0000
Message-ID: <590978.patch.3c7d9c961b16@nixpkgs.nixlore.dev>
In-Reply-To: <590978@nixpkgs.nixlore.dev>
References: <590978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590978/commits/3c7d9c961b1600c8253eccf2feb3198199cde42b
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No more activity in upstream's repo since 2023-01.
sponsorblock-minimal is a maintained alternative in nixpkgs
that covers its main use (segment skipping).
---
 pkgs/by-name/mp/mpv/scripts.nix              |  1 +
 pkgs/by-name/mp/mpv/scripts/sponsorblock.nix | 52 --------------------
 2 files changed, 1 insertion(+), 52 deletions(-)
 delete mode 100644 pkgs/by-name/mp/mpv/scripts/sponsorblock.nix

diff --git a/pkgs/by-name/mp/mpv/scripts.nix b/pkgs/by-name/mp/mpv/scripts.nix
index 073b91ca60ec..13a5af8d78ac 100644
--- a/pkgs/by-name/mp/mpv/scripts.nix
+++ b/pkgs/by-name/mp/mpv/scripts.nix
@@ -111,6 +111,7 @@ let
       seekTo
       ; # added 2024-11-28
     mpv-cheatsheet = throw "'mpv-cheatsheet' is no longer maintained, use 'mpv-cheatsheet-ng' instead"; # added 2026-02-13
+    sponsorblock = throw "'sponsorblock' is no longer maintained, use 'sponsorblock-minimal' instead"; # added 2026-11-20
     youtube-quality = throw "'youtube-quality' is no longer maintained, use 'quality-menu' instead"; # added 2023-07-14
   };
 in
diff --git a/pkgs/by-name/mp/mpv/scripts/sponsorblock.nix b/pkgs/by-name/mp/mpv/scripts/sponsorblock.nix
deleted file mode 100644
index b65646c079a5..000000000000
--- a/pkgs/by-name/mp/mpv/scripts/sponsorblock.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  buildLua,
-  fetchFromGitHub,
-  fetchpatch,
-  python3,
-  nix-update-script,
-}:
-
-# Usage: `pkgs.mpv.override { scripts = [ pkgs.mpvScripts.sponsorblock ]; }`
-buildLua {
-  pname = "mpv_sponsorblock";
-  version = "0-unstable-2023-01-30";
-
-  src = fetchFromGitHub {
-    owner = "po5";
-    repo = "mpv_sponsorblock";
-    rev = "7785c1477103f2fafabfd65fdcf28ef26e6d7f0d";
-    sha256 = "sha256-iUXaTWWFEdxhxClu2NYbQcThlvYty3A2dEYGooeAVAQ=";
-  };
-
-  patches = [
-    # Use XDG_DATA_HOME and XDG_CACHE_HOME if defined for UID and DB
-    # Necessary to avoid sponsorblock to write in the nix store at runtime.
-    # https://github.com/po5/mpv_sponsorblock/pull/17
-    (fetchpatch {
-      url = "https://github.com/po5/mpv_sponsorblock/pull/17/commits/e65b360a7d03a3430b4829e457a6670b2f617b09.patch";
-      sha256 = "00wv0pvbz0dz2ibka66zhl2jk0pil4pyv6ipjfz37i81q6szyhs5";
-    })
-    (fetchpatch {
-      url = "https://github.com/po5/mpv_sponsorblock/pull/17/commits/3832304d959205e99120a14c0560ed3c37104b08.patch";
-      sha256 = "149ffvn714n2m3mqs8mgrbs24bcr74kqfkx7wyql36ndhm88xd2z";
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace sponsorblock.lua \
-      --replace-fail "python3" "${lib.getExe python3}" \
-      --replace-fail 'mp.find_config_file("scripts")' "\"$out/share/mpv/scripts\""
-  '';
-
-  extraScriptsToCopy = [ "sponsorblock_shared" ];
-
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
-
-  meta = {
-    description = "Script for mpv to skip sponsored segments of YouTube videos";
-    homepage = "https://github.com/po5/mpv_sponsorblock";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ euxane ];
-  };
-}
