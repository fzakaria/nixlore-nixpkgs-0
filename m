From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zeekstd: add updateScript
Date: Tue, 19 May 2026 21:14:27 +0000
Message-ID: <522072.patch.12cb51ce75b3@nixpkgs.nixlore.dev>
In-Reply-To: <522072@nixpkgs.nixlore.dev>
References: <522072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522072/commits/12cb51ce75b39b2f17004665bd9b2ee2b1de9c7c
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeekstd/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ze/zeekstd/package.nix b/pkgs/by-name/ze/zeekstd/package.nix
index f249b05ed35b..be0e22e21f29 100644
--- a/pkgs/by-name/ze/zeekstd/package.nix
+++ b/pkgs/by-name/ze/zeekstd/package.nix
@@ -1,7 +1,10 @@
 {
   fetchFromGitHub,
+  jq,
   lib,
+  nix-update,
   rustPlatform,
+  writeShellScript,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zeekstd";
@@ -16,6 +19,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-0wqRDhopbSfILABEpjuTLfOuwIH+5jzTVl9av7+7098=";
 
+  passthru.updateScript = writeShellScript "update-zeekstd" ''
+    latestVersion=$(curl ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --fail --silent https://api.github.com/repos/rorosen/zeekstd/releases/latest | ${lib.getExe jq} --raw-output .tag_name | sed -E 's/^v([0-9.]+)-cli$/\1/')
+    ${lib.getExe nix-update} zeekstd --version $latestVersion
+  '';
+
   meta = {
     description = "CLI tool that works with the zstd seekable format";
     homepage = "https://github.com/rorosen/zeekstd";
