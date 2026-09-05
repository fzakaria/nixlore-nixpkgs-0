From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] check: enable strictDeps
Date: Sat, 05 Sep 2026 11:06:27 +0000
Message-ID: <560163.patch.4f809b189309@nixpkgs.nixlore.dev>
In-Reply-To: <560163@nixpkgs.nixlore.dev>
References: <560163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560163/commits/4f809b189309078605922b34a6056e8d7dfbd7e0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/check/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ch/check/package.nix b/pkgs/by-name/ch/check/package.nix
index caa7223352ec..5527d18144b6 100644
--- a/pkgs/by-name/ch/check/package.nix
+++ b/pkgs/by-name/ch/check/package.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
     stdenv.hostPlatform.isMusl && (stdenv.hostPlatform != stdenv.buildPlatform)
   ) [ "fortify" ];
 
+  strictDeps = true;
+
   # Test can randomly fail: https://hydra.nixos.org/build/7243912
   doCheck = false;
 
