From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] chroma: modernize
Date: Sun, 05 Apr 2026 17:14:16 +0000
Message-ID: <507001.patch.36d20b52473d@nixpkgs.nixlore.dev>
In-Reply-To: <507001@nixpkgs.nixlore.dev>
References: <507001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507001/commits/36d20b52473d7ec9b90784f25b026e47dc5f0d80
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chroma/package.nix | 23 +++++++----------------
 pkgs/by-name/ch/chroma/src.json    | 14 --------------
 2 files changed, 7 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/by-name/ch/chroma/src.json

diff --git a/pkgs/by-name/ch/chroma/package.nix b/pkgs/by-name/ch/chroma/package.nix
index 42a9a9943b18..400139e25a2c 100644
--- a/pkgs/by-name/ch/chroma/package.nix
+++ b/pkgs/by-name/ch/chroma/package.nix
@@ -4,21 +4,15 @@
   fetchFromGitHub,
 }:
 
-let
-  srcInfo = lib.importJSON ./src.json;
-in
-
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "chroma";
   version = "2.22.0";
 
-  # To update:
-  # nix-prefetch-git --rev v${version} https://github.com/alecthomas/chroma.git > src.json
   src = fetchFromGitHub {
     owner = "alecthomas";
     repo = "chroma";
-    rev = "v${version}";
-    inherit (srcInfo) sha256;
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9T7PBmv8cEPcb09gFhOp5yiODevcpTzzMAkrvmjvm/I=";
   };
 
   vendorHash = "sha256-kzlXrIMSa5C4UFt+BiMh6NedelQG49OxYbreeWhCb80=";
@@ -27,12 +21,9 @@ buildGoModule rec {
 
   # substitute version info as done in goreleaser builds
   ldflags = [
-    "-X"
-    "main.version=${version}"
-    "-X"
-    "main.commit=${srcInfo.rev}"
-    "-X"
-    "main.date=${srcInfo.date}"
+    "-X=main.version=${finalAttrs.version}"
+    "-X=main.commit=${finalAttrs.src.tag}"
+    "-X=main.date=1970-01-01T00:00:00Z"
   ];
 
   meta = {
@@ -42,4 +33,4 @@ buildGoModule rec {
     maintainers = [ lib.maintainers.sternenseemann ];
     mainProgram = "chroma";
   };
-}
+})
diff --git a/pkgs/by-name/ch/chroma/src.json b/pkgs/by-name/ch/chroma/src.json
deleted file mode 100644
index 2ae37368251d..000000000000
--- a/pkgs/by-name/ch/chroma/src.json
+++ /dev/null
@@ -1,14 +0,0 @@
-{
-  "url": "https://github.com/alecthomas/chroma.git",
-  "rev": "467c878aa553cdb4b0d486a534ea744f6ac7ef5e",
-  "date": "2026-01-10T09:37:30+11:00",
-  "path": "/nix/store/qkfgjvpw8j5rkfgh687kxzkv8ac9apba-chroma",
-  "sha256": "1wlvxxlbwaq963rkr9fwxc6qwa77m49icq2gdzf46w7wdc3cygpm",
-  "hash": "sha256-9T7PBmv8cEPcb09gFhOp5yiODevcpTzzMAkrvmjvm/I=",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "fetchTags": false,
-  "leaveDotGit": false,
-  "rootDir": ""
-}
