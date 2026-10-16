From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxpm: enable structuredAttrs
Date: Fri, 16 Oct 2026 23:15:29 +0000
Message-ID: <575029.patch.0892da857b92@nixpkgs.nixlore.dev>
In-Reply-To: <575029@nixpkgs.nixlore.dev>
References: <575029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575029/commits/0892da857b92a41afe590551b65877615542ba77
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxpm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxpm/package.nix b/pkgs/by-name/li/libxpm/package.nix
index 09336f30f930..0af528c401ab 100644
--- a/pkgs/by-name/li/libxpm/package.nix
+++ b/pkgs/by-name/li/libxpm/package.nix
@@ -52,6 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
     XPM_PATH_UNCOMPRESS = lib.makeBinPath [ gzip ];
   };
 
+  __structuredAttrs = true;
+
   passthru = {
     updateScript = writeScript "update-${finalAttrs.pname}" ''
       #!/usr/bin/env nix-shell
