From: "Nano Twerpus" <nanotwerp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] file: disable `landlock` sandbox
Date: Sat, 11 Jul 2026 15:03:45 +0000
Message-ID: <540779.patch.73d22c168e0f@nixpkgs.nixlore.dev>
In-Reply-To: <540779@nixpkgs.nixlore.dev>
References: <540779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540779/commits/73d22c168e0f00a9be4aa7258cef28ef70f89486
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/file/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/misc/file/default.nix b/pkgs/tools/misc/file/default.nix
index da9968755584..7448f4940733 100644
--- a/pkgs/tools/misc/file/default.nix
+++ b/pkgs/tools/misc/file/default.nix
@@ -40,6 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [ zlib ] ++ lib.optional stdenv.hostPlatform.isMinGW libgnurx;
 
+  configureFlags = [
+    "--disable-landlock" # Landlock causes permissions issues that breaks MIME type detection and breaks tests for `patool`
+  ];
+
   # https://bugs.astron.com/view.php?id=382
   doCheck = !stdenv.buildPlatform.isMusl;
 
