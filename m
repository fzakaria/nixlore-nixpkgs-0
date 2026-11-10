From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] shadowsocks-qtun-plugin: add updateScript
Date: Tue, 10 Nov 2026 22:56:14 +0000
Message-ID: <586446.patch.df7ef60ec751@nixpkgs.nixlore.dev>
In-Reply-To: <586446@nixpkgs.nixlore.dev>
References: <586446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586446/commits/df7ef60ec751267aadd508d90cb673f1a4be2ef5
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version is <version>-unstable-<date> and src is pinned by rev, so the generic rewriter finds only the release version, which is not newer than the unstable version, and the bot skips the package. nix-update with --version=branch moves to the newest commit. No derivation changes.

Assisted-by: Claude Code
---
 pkgs/by-name/sh/shadowsocks-qtun-plugin/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sh/shadowsocks-qtun-plugin/package.nix b/pkgs/by-name/sh/shadowsocks-qtun-plugin/package.nix
index 347ac5550160..85f5204b1704 100644
--- a/pkgs/by-name/sh/shadowsocks-qtun-plugin/package.nix
+++ b/pkgs/by-name/sh/shadowsocks-qtun-plugin/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage {
@@ -17,6 +18,10 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-iIqN25t9GxQ4jC5NtpOuDztdS+mCnEh7oDJXm9PivOo=";
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     description = "Yet another SIP003 plugin based on IETF-QUIC";
     homepage = "https://github.com/shadowsocks/qtun";
