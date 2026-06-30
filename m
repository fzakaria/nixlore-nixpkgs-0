From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/26] tokei: opt out of forced system deps
Date: Tue, 30 Jun 2026 15:52:40 +0000
Message-ID: <537108.patch.8929329d4b2c@nixpkgs.nixlore.dev>
In-Reply-To: <537108@nixpkgs.nixlore.dev>
References: <537108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537108/commits/8929329d4b2c34b85ec99ce62fa81b77c47e3f7f
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tokei/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/to/tokei/package.nix b/pkgs/by-name/to/tokei/package.nix
index 71db1364581f..0a4911c89e62 100644
--- a/pkgs/by-name/to/tokei/package.nix
+++ b/pkgs/by-name/to/tokei/package.nix
@@ -26,6 +26,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   checkInputs = lib.optionals stdenv.hostPlatform.isDarwin [ zlib ];
 
+  dontCargoUseSystemLibs = true;
+
   # enable all output formats
   buildFeatures = [ "all" ];
 
