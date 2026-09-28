From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wl-clipboard-rs: add update script
Date: Mon, 28 Sep 2026 06:56:34 +0000
Message-ID: <567758.patch.6d8f970db189@nixpkgs.nixlore.dev>
In-Reply-To: <567758@nixpkgs.nixlore.dev>
References: <567758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567758/commits/6d8f970db18923595ab4575bb26b35e5033979a7
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-clipboard-rs/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/wl/wl-clipboard-rs/package.nix b/pkgs/by-name/wl/wl-clipboard-rs/package.nix
index e1f2923395df..d0c7761a0087 100644
--- a/pkgs/by-name/wl/wl-clipboard-rs/package.nix
+++ b/pkgs/by-name/wl/wl-clipboard-rs/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   wayland,
   withNativeLibs ? false,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wl-clipboard-rs";
@@ -70,6 +71,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --zsh target/completions/_wl-paste
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Command-line copy/paste utilities for Wayland, written in Rust";
     homepage = "https://github.com/YaLTeR/wl-clipboard-rs";
