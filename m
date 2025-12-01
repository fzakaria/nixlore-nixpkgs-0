From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] break-time: mark vulnerable
Date: Mon, 01 Dec 2025 23:11:23 +0000
Message-ID: <466970.patch.28a435f862bd@nixpkgs.nixlore.dev>
In-Reply-To: <466970@nixpkgs.nixlore.dev>
References: <466970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466970/commits/28a435f862bd7f6fbab85ee69622d484bf070c99
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unmaintained upstream, and has the following issues in dependencies:
  * GHSA-8qv2-5vq6-g2g7
  * GHSA-2xpg-3hx4-fm9r
  * GHSA-3288-cwgw-ch86
  * GHSA-3cj3-jrrp-9rxf
  * GHSA-mp6r-fgw2-rxfx
  * GHSA-5h46-h7hh-c6x9
  * and others
---
 pkgs/by-name/br/break-time/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/br/break-time/package.nix b/pkgs/by-name/br/break-time/package.nix
index a2d7f3bdaf05..cf56a7702d26 100644
--- a/pkgs/by-name/br/break-time/package.nix
+++ b/pkgs/by-name/br/break-time/package.nix
@@ -44,6 +44,16 @@ rustPlatform.buildRustPackage rec {
     description = "Break timer that forces you to take a break";
     mainProgram = "break-time";
     homepage = "https://github.com/cdepillabout/break-time";
+    knownVulnerabilities = [
+      "Unmaintained upstream, and has the following issues in dependencies:"
+      "GHSA-8qv2-5vq6-g2g7"
+      "GHSA-2xpg-3hx4-fm9r"
+      "GHSA-3288-cwgw-ch86"
+      "GHSA-3cj3-jrrp-9rxf"
+      "GHSA-mp6r-fgw2-rxfx"
+      "GHSA-5h46-h7hh-c6x9"
+      "and others"
+    ];
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ cdepillabout ];
     platforms = platforms.linux;
