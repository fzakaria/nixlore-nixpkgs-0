From: "GnomedDev" <daisy2005thomas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] azahar: Run preInstall and postInstall in installPhase
Date: Sun, 22 Mar 2026 11:35:43 +0000
Message-ID: <502181.patch.1fefaf1db20c@nixpkgs.nixlore.dev>
In-Reply-To: <502181@nixpkgs.nixlore.dev>
References: <502181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502181/commits/1fefaf1db20c30f5cfeee339f6d420ea7e04d26c
X-GitHub-Login: GnomedDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azahar/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
index 2aae283d6e8c..0edc749c12e1 100644
--- a/pkgs/by-name/az/azahar/package.nix
+++ b/pkgs/by-name/az/azahar/package.nix
@@ -148,10 +148,14 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   installPhase = optionalString stdenv.isDarwin ''
+    runHook preInstall
+
     mkdir -p $out/Applications $out/bin
 
     cp ./bin/Release/${finalAttrs.pname}-room $out/bin
     cp -r ./bin/Release/${finalAttrs.pname}.app $out/Applications
+
+    runHook postInstall
   '';
 
   preFixup = ''
