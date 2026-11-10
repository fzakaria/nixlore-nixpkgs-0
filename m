From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maa-cli: fix build with system libgit2
Date: Tue, 10 Nov 2026 15:12:19 +0000
Message-ID: <586175.patch.b78788412118@nixpkgs.nixlore.dev>
In-Reply-To: <586175@nixpkgs.nixlore.dev>
References: <586175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586175/commits/b7878841211878cad8c924646114098fd939204e
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maa-cli/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/maa-cli/package.nix b/pkgs/by-name/ma/maa-cli/package.nix
index 802b24048418..91448a2fcc46 100644
--- a/pkgs/by-name/ma/maa-cli/package.nix
+++ b/pkgs/by-name/ma/maa-cli/package.nix
@@ -7,6 +7,7 @@
   makeWrapper,
   pkg-config,
   openssl,
+  libgit2,
   maa-assistant-arknights,
   android-tools,
   git,
@@ -29,7 +30,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    libgit2
+  ];
 
   nativeCheckInputs = [ git ];
 
