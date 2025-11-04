From: "Nathan Henrie" <nate@n8henrie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeal: fix build on darwin
Date: Tue, 04 Nov 2025 20:46:20 +0000
Message-ID: <458593.patch.fe399413e1b2@nixpkgs.nixlore.dev>
In-Reply-To: <458593@nixpkgs.nixlore.dev>
References: <458593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458593/commits/fe399413e1b285983900b3ebcdea93b4de4e75c0
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeal/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ze/zeal/package.nix b/pkgs/by-name/ze/zeal/package.nix
index fbcb0ce56783..ab65873822c8 100644
--- a/pkgs/by-name/ze/zeal/package.nix
+++ b/pkgs/by-name/ze/zeal/package.nix
@@ -47,6 +47,16 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ZEAL_RELEASE_BUILD" true)
   ];
 
+  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    runHook preInstall
+
+    mkdir -p $out/{Applications,bin}
+    cp -r Zeal.app $out/Applications
+    ln -s $out/Applications/Zeal.app/Contents/MacOS/Zeal $out/bin/zeal
+
+    runHook postInstall
+  '';
+
   meta = {
     description = "Simple offline API documentation browser";
     longDescription = ''
