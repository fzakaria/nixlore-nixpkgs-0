From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] airdrop-cli: disable SwiftPM install phase
Date: Sun, 30 Aug 2026 03:43:19 +0000
Message-ID: <557896.patch.fdccfa8b361a@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/fdccfa8b361abd0df80d094045a8d52d2e59b5be
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

airdrop-cli expects to rely on the install phase defined in its
`Makefile`.
---
 pkgs/by-name/ai/airdrop-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ai/airdrop-cli/package.nix b/pkgs/by-name/ai/airdrop-cli/package.nix
index 0b60f966e5d6..880416260f1b 100644
--- a/pkgs/by-name/ai/airdrop-cli/package.nix
+++ b/pkgs/by-name/ai/airdrop-cli/package.nix
@@ -27,6 +27,8 @@ swiftPackages.stdenv.mkDerivation {
     "PREFIX=$(out)"
   ];
 
+  dontUseSwiftpmInstall = true;
+
   meta = {
     description = "Use Airdrop from the CLI on macOS written in Swift";
     homepage = "https://github.com/vldmrkl/airdrop-cli";
