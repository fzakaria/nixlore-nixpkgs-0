From: "undefined" <i@undefined.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-mongodb-exporter: add gssapi support
Date: Thu, 26 Feb 2026 19:51:44 +0000
Message-ID: <494469.patch.9dcad0adead6@nixpkgs.nixlore.dev>
In-Reply-To: <494469@nixpkgs.nixlore.dev>
References: <494469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494469/commits/9dcad0adead60796573df1f74d39646825d60995
X-GitHub-Login: undefined-moe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: DESPsyched <priyanshu.tripathi@deshaw.com>
---
 pkgs/by-name/pr/prometheus-mongodb-exporter/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pr/prometheus-mongodb-exporter/package.nix b/pkgs/by-name/pr/prometheus-mongodb-exporter/package.nix
index 55a4168b977c..b8f48225a31f 100644
--- a/pkgs/by-name/pr/prometheus-mongodb-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-mongodb-exporter/package.nix
@@ -2,6 +2,8 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  krb5,
+  withGssapi ? true,
 }:
 
 buildGoModule rec {
@@ -17,6 +19,10 @@ buildGoModule rec {
 
   vendorHash = "sha256-1yTSQ3ktAtUfy2nKm98hFX+A7eR0z5FoKbM2vAJQWbU=";
 
+  buildInputs = lib.optionals withGssapi [ krb5 ];
+
+  tags = lib.optionals withGssapi [ "gssapi" ];
+
   ldflags = [
     "-s"
     "-w"
