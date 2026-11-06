From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libb2: enable strictDeps
Date: Fri, 06 Nov 2026 16:27:59 +0000
Message-ID: <584082.patch.4af63e7c08c3@nixpkgs.nixlore.dev>
In-Reply-To: <584082@nixpkgs.nixlore.dev>
References: <584082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584082/commits/4af63e7c08c34c53aa399ccdcd48eef991af6cea
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libb2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libb2/package.nix b/pkgs/by-name/li/libb2/package.nix
index e627539ba462..5f3b666afbd3 100644
--- a/pkgs/by-name/li/libb2/package.nix
+++ b/pkgs/by-name/li/libb2/package.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
+  strictDeps = true;
+
   configureFlags = lib.optional stdenv.hostPlatform.isx86 "--enable-fat=yes";
 
   enableParallelBuilding = true;
