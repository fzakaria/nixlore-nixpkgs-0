From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] papra: add nix-update-script
Date: Tue, 07 Apr 2026 19:24:29 +0000
Message-ID: <507696.patch.acf557b1f888@nixpkgs.nixlore.dev>
In-Reply-To: <507696@nixpkgs.nixlore.dev>
References: <507696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507696/commits/acf557b1f888248ad8b377787e7c3c8027511b6b
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/papra/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pa/papra/package.nix b/pkgs/by-name/pa/papra/package.nix
index 267178a7f302..a533cf5bf351 100644
--- a/pkgs/by-name/pa/papra/package.nix
+++ b/pkgs/by-name/pa/papra/package.nix
@@ -11,6 +11,7 @@
   vips,
   pkg-config,
   python3,
+  nix-update-script,
 }:
 let
   pnpm = pnpm_10;
@@ -92,6 +93,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Open-source document management platform designed to help you organize, secure, and archive your files effortlessly.";
     homepage = "https://papra.app/";
