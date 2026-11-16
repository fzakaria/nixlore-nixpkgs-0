From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libusb1: prepare macro directory before autoreconf
Date: Mon, 16 Nov 2026 15:40:31 +0000
Message-ID: <589065.patch.d7694194eecc@nixpkgs.nixlore.dev>
In-Reply-To: <589065@nixpkgs.nixlore.dev>
References: <589065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589065/commits/d7694194eecc88ff349939683d3f822cd2f6b4f8
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/li/libusb1/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libusb1/package.nix b/pkgs/by-name/li/libusb1/package.nix
index 985ea9c9af11..250028f96144 100644
--- a/pkgs/by-name/li/libusb1/package.nix
+++ b/pkgs/by-name/li/libusb1/package.nix
@@ -44,6 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  preAutoreconf = "mkdir -p m4";
+
   dontDisableStatic = withStatic;
 
   # libusb-1.0.rc:11: fatal error: opening dependency file .deps/libusb-1.0.Tpo: No such file or directory
