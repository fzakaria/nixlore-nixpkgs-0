From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerospace: preserve the vendor signature on Darwin
Date: Sat, 28 Nov 2026 07:52:29 +0000
Message-ID: <594484.patch.7466a6fe4e70@nixpkgs.nixlore.dev>
In-Reply-To: <594484@nixpkgs.nixlore.dev>
References: <594484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594484/commits/7466a6fe4e7007322b58ad8f904337d0351712d6
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/ae/aerospace/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
index d509df442e33..f4552cc3b2ca 100644
--- a/pkgs/by-name/ae/aerospace/package.nix
+++ b/pkgs/by-name/ae/aerospace/package.nix
@@ -21,6 +21,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-JHXtF3IKUbge7z2cMBi4L9IruiByNPCIKugLe4ymvys=";
   };
 
+  # Stripping replaces the signature on the vendor-signed app.
+  dontStrip = true;
+
   nativeBuildInputs = [ installShellFiles ];
 
   installPhase = ''
