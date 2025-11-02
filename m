From: "Vladimir Panteleev" <git@cy.md>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] btdu: Add man page
Date: Sun, 02 Nov 2025 18:44:46 +0000
Message-ID: <457875.patch.ec2873e676fe@nixpkgs.nixlore.dev>
In-Reply-To: <457875@nixpkgs.nixlore.dev>
References: <457875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457875/commits/ec2873e676fe8c9695e47ac97bd42b585fe041ee
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generate and install the man page using btdu's built-in --man option.
---
 pkgs/by-name/bt/btdu/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bt/btdu/package.nix b/pkgs/by-name/bt/btdu/package.nix
index 6612306aa49e..617426d26099 100644
--- a/pkgs/by-name/bt/btdu/package.nix
+++ b/pkgs/by-name/bt/btdu/package.nix
@@ -27,6 +27,8 @@ buildDubPackage rec {
   installPhase = ''
     runHook preInstall
     install -Dm755 btdu -t $out/bin
+    ./btdu --man "" > btdu.1
+    install -Dm644 btdu.1 -t $out/share/man/man1
     runHook postInstall
   '';
 
