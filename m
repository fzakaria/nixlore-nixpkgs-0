From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] codexbar: fix nixpkgs-vet
Date: Mon, 22 Jun 2026 16:50:27 +0000
Message-ID: <534311.patch.8b81a06a5e64@nixpkgs.nixlore.dev>
In-Reply-To: <534311@nixpkgs.nixlore.dev>
References: <534311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534311/commits/8b81a06a5e6441a75cc362d760e0b0d3043a0f02
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codexbar/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/codexbar/package.nix b/pkgs/by-name/co/codexbar/package.nix
index d947f1d754c2..85f6342d1802 100644
--- a/pkgs/by-name/co/codexbar/package.nix
+++ b/pkgs/by-name/co/codexbar/package.nix
@@ -9,6 +9,8 @@
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "codexbar";
   version = "0.37.2";
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchurl {
     url = "https://github.com/steipete/CodexBar/releases/download/v${finalAttrs.version}/CodexBar-macos-universal-${finalAttrs.version}.zip";
