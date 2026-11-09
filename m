From: "ginkogruen" <jasper@wolter-koeln.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncspot: use system aws-lc
Date: Mon, 09 Nov 2026 01:07:06 +0000
Message-ID: <585208.patch.f344c7243ff1@nixpkgs.nixlore.dev>
In-Reply-To: <585208@nixpkgs.nixlore.dev>
References: <585208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585208/commits/f344c7243ff14c3b881344388c6b07c50fa52b5d
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncspot/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/nc/ncspot/package.nix b/pkgs/by-name/nc/ncspot/package.nix
index 5d7a2f0e2b7a..f51c262fbd99 100644
--- a/pkgs/by-name/nc/ncspot/package.nix
+++ b/pkgs/by-name/nc/ncspot/package.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   libpulseaudio,
   libxcb,
+  aws-lc,
   ncurses,
   nix-update-script,
   openssl,
@@ -44,6 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [ pkg-config ] ++ lib.optional withClipboard python3;
 
   buildInputs = [
+    aws-lc
     ncurses
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux openssl
