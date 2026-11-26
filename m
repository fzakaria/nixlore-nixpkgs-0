From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] x264: enable strictDeps, enable structuredAttrs
Date: Thu, 26 Nov 2026 21:28:16 +0000
Message-ID: <593858.patch.f5c4e9b27ca0@nixpkgs.nixlore.dev>
In-Reply-To: <593858@nixpkgs.nixlore.dev>
References: <593858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593858/commits/f5c4e9b27ca08ef5fe0ca223b04134d604b3b8ec
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x2/x264/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/x2/x264/package.nix b/pkgs/by-name/x2/x264/package.nix
index 0ebdba5a0c83..fd674e232841 100644
--- a/pkgs/by-name/x2/x264/package.nix
+++ b/pkgs/by-name/x2/x264/package.nix
@@ -60,6 +60,9 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = lib.optional stdenv.hostPlatform.isx86 nasm;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     description = "Library for encoding H264/AVC video streams";
     mainProgram = "x264";
