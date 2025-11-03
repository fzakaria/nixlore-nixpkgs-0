From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pizauth: add systemd user services
Date: Mon, 03 Nov 2025 15:54:09 +0000
Message-ID: <458140.patch.64441ef9c19b@nixpkgs.nixlore.dev>
In-Reply-To: <458140@nixpkgs.nixlore.dev>
References: <458140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458140/commits/64441ef9c19bf500d039e674bd765a80fb4cd32a
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pizauth/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pi/pizauth/package.nix b/pkgs/by-name/pi/pizauth/package.nix
index 9d8ab68b89bd..1722b3c0872c 100644
--- a/pkgs/by-name/pi/pizauth/package.nix
+++ b/pkgs/by-name/pi/pizauth/package.nix
@@ -27,6 +27,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --fish share/fish/pizauth.fish
 
     installManPage pizauth.1 pizauth.conf.5
+
+    substituteInPlace lib/systemd/user/pizauth.service \
+      --replace-fail /usr/bin/pizauth "$out/bin/pizauth"
+    install -Dm444 lib/systemd/user/pizauth{,-*}.service -t $out/lib/systemd/user
   '';
 
   passthru.updateScript = nix-update-script { };
