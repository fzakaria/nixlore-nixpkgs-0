From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] pizauth: fix build on darwin
Date: Fri, 23 Oct 2026 07:23:29 +0000
Message-ID: <577695.patch.b11f5d6bd058@nixpkgs.nixlore.dev>
In-Reply-To: <577695@nixpkgs.nixlore.dev>
References: <577695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577695/commits/b11f5d6bd058fd19918c43a84cfb8cc315ecaca2
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pizauth/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pi/pizauth/package.nix b/pkgs/by-name/pi/pizauth/package.nix
index 1d067cbc398f..023bbdca7da9 100644
--- a/pkgs/by-name/pi/pizauth/package.nix
+++ b/pkgs/by-name/pi/pizauth/package.nix
@@ -47,6 +47,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=token_renewal"
   ];
 
+  # Integration tests start a mock OAuth server on localhost.
+  __darwinAllowLocalNetworking = true;
+
   passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=pizauth-(.*)" ]; };
 
   meta = {
