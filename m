From: "secufoe" <135814375+secufoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mstflint: fix cross shebangs
Date: Fri, 24 Apr 2026 10:35:34 +0000
Message-ID: <513048.patch.a246074a85cd@nixpkgs.nixlore.dev>
In-Reply-To: <513048@nixpkgs.nixlore.dev>
References: <513048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513048/commits/a246074a85cd532b56804ffc46de7d4ad1bf9d8d
X-GitHub-Login: secufoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/mstflint/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ms/mstflint/package.nix b/pkgs/by-name/ms/mstflint/package.nix
index 50dbc53f75b3..bcf9509948c3 100644
--- a/pkgs/by-name/ms/mstflint/package.nix
+++ b/pkgs/by-name/ms/mstflint/package.nix
@@ -7,6 +7,7 @@
   zlib,
   xz,
   expat,
+  bashNonInteractive,
   boost,
   curl,
   pkg-config,
@@ -51,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
   ]
   ++ lib.optionals (!onlyFirmwareUpdater) [
+    bashNonInteractive
     boost
     curl
     expat
