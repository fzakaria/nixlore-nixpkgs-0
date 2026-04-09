From: "Antti Harju" <antti@harju.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] action-validator: fix cli --version output
Date: Thu, 09 Apr 2026 20:08:21 +0000
Message-ID: <508416.patch.ab47f5e91e7c@nixpkgs.nixlore.dev>
In-Reply-To: <508416@nixpkgs.nixlore.dev>
References: <508416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508416/commits/ab47f5e91e7c92c6b18b90784ae0859bbe3f6526
X-GitHub-Login: anttiharju
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/action-validator/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ac/action-validator/package.nix b/pkgs/by-name/ac/action-validator/package.nix
index 562f8520b7a5..57801bf6d18b 100644
--- a/pkgs/by-name/ac/action-validator/package.nix
+++ b/pkgs/by-name/ac/action-validator/package.nix
@@ -23,6 +23,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  postPatch = ''
+    substituteInPlace Cargo.toml --replace-fail 'version = "0.0.0-git"' 'version = "${finalAttrs.version}"'
+  '';
+
   nativeBuildInputs = [ makeWrapper ];
 
   nativeCheckInputs = [ gitMinimal ];
