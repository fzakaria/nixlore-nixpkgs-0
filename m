From: "Samuel Silva" <samuel@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] renode-unstable{,-bin}: set pos for nixpkgs-update
Date: Wed, 18 Nov 2026 16:31:29 +0000
Message-ID: <589986.patch.4af1e2f8c6bd@nixpkgs.nixlore.dev>
In-Reply-To: <589986@nixpkgs.nixlore.dev>
References: <589986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589986/commits/4af1e2f8c6bd871b604d51dec683b6462626a369
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/by-name/re/renode-unstable-bin/package.nix | 3 +++
 pkgs/by-name/re/renode-unstable/package.nix     | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/by-name/re/renode-unstable-bin/package.nix b/pkgs/by-name/re/renode-unstable-bin/package.nix
index 9c89bf9da81e..f4837802bd75 100644
--- a/pkgs/by-name/re/renode-unstable-bin/package.nix
+++ b/pkgs/by-name/re/renode-unstable-bin/package.nix
@@ -7,6 +7,9 @@ renode-bin.overrideAttrs (
   finalAttrs: _: {
     pname = "renode-unstable";
     version = "1.17.0+20261026git04cafbb29";
+    # Point meta.position here instead of renode-bin/package.nix so
+    # nixpkgs-update edits the right file.
+    pos = __curPos;
 
     src = fetchurl {
       url = "https://builds.renode.io/renode-${finalAttrs.version}.linux.tar.gz";
diff --git a/pkgs/by-name/re/renode-unstable/package.nix b/pkgs/by-name/re/renode-unstable/package.nix
index 3f4fb77237cd..82549c0b4181 100644
--- a/pkgs/by-name/re/renode-unstable/package.nix
+++ b/pkgs/by-name/re/renode-unstable/package.nix
@@ -13,6 +13,9 @@ renode.overrideAttrs (
   finalAttrs: old: {
     pname = "renode-unstable";
     version = "1.17.0-unstable-2026-10-12";
+    # Point meta.position here instead of renode/package.nix so nixpkgs-update
+    # edits the right file.
+    pos = __curPos;
 
     src = fetchFromGitHub {
       owner = "renode";
