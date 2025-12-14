From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nexttrace: fix build on darwin
Date: Sun, 14 Dec 2025 15:15:20 +0000
Message-ID: <470759.patch.fcbe52ccff28@nixpkgs.nixlore.dev>
In-Reply-To: <470759@nixpkgs.nixlore.dev>
References: <470759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470759/commits/fcbe52ccff28770c36db5bd267334605aa3f23b7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 263a52ea8faa3400e84aca1c0982c27fadb7adf3)
---
 pkgs/by-name/ne/nexttrace/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ne/nexttrace/package.nix b/pkgs/by-name/ne/nexttrace/package.nix
index 9ae637fe88d7..ab479ca8f21e 100644
--- a/pkgs/by-name/ne/nexttrace/package.nix
+++ b/pkgs/by-name/ne/nexttrace/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  libpcap,
 }:
 
 buildGoModule rec {
@@ -16,6 +17,8 @@ buildGoModule rec {
   };
   vendorHash = "sha256-jJJXQIv91IkUhIIyMlZUxnx6LzPEtgbjizhDGUu9ZZE=";
 
+  buildInputs = [ libpcap ];
+
   doCheck = false; # Tests require a network connection.
 
   ldflags = [
