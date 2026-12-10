From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pairdrop: mark as vulnerable
Date: Thu, 10 Dec 2026 01:30:00 +0000
Message-ID: <600118.patch.ecb22c9f129d@nixpkgs.nixlore.dev>
In-Reply-To: <600118@nixpkgs.nixlore.dev>
References: <600118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600118/commits/ecb22c9f129dd88888ea1aa9e41252906baa37de
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #572838
Closes #599286

(cherry picked from commit 4c2247830a33cd3dbd81edcb333209f336c61698)
---
 pkgs/by-name/pa/pairdrop/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pa/pairdrop/package.nix b/pkgs/by-name/pa/pairdrop/package.nix
index ff976b7b1504..4b189fa3aeb4 100644
--- a/pkgs/by-name/pa/pairdrop/package.nix
+++ b/pkgs/by-name/pa/pairdrop/package.nix
@@ -51,6 +51,13 @@ buildNpmPackage rec {
       Send images, documents or text via peer to peer connection to devices in the same local network/Wi-Fi or to paired devices.
     '';
     homepage = "https://github.com/schlagmichdoch/PairDrop";
+    knownVulnerabilities = [
+      "Upstream project is not very active and has not addressed reported and published security vulnerabilities"
+      "CVE-2026-108555: IP Spoofing via cf-connecting-ip Header"
+      "CVE-2026-142300: Prototype Pollution via __proto__ Public Room ID"
+      "CVE-2026-142304: Pairing Key Brute Force via Per-Connection Rate Limiting"
+      "Other vulnerabilities reported on the project's issue tracker"
+    ];
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       diogotcorreia
