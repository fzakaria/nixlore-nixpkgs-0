From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] wttrbar: Add OpenSSL dependency
Date: Sat, 02 Aug 2025 13:29:13 +0000
Message-ID: <430376.patch.ce7f9692fa33@nixpkgs.nixlore.dev>
In-Reply-To: <430376@nixpkgs.nixlore.dev>
References: <430376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430376/commits/ce7f9692fa33564e0ee7fb2b183ee64a9f531b07
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wttrbar requires OpenSSL through the following dependency chain:
hyper-tls → native-tls (→ openssl) → openssl-sys.
---
 pkgs/by-name/wt/wttrbar/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/wt/wttrbar/package.nix b/pkgs/by-name/wt/wttrbar/package.nix
index 23f774a4510c..38e049f16206 100644
--- a/pkgs/by-name/wt/wttrbar/package.nix
+++ b/pkgs/by-name/wt/wttrbar/package.nix
@@ -2,6 +2,8 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  pkg-config,
+  openssl,
   nix-update-script,
 }:
 
@@ -18,6 +20,9 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-WMRDUAefYjXY03EqTZf3VNJuypxu07RTyDmdlB6a0kk=";
 
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
