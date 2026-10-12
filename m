From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openjpeg: enable strictDeps
Date: Mon, 12 Oct 2026 19:37:48 +0000
Message-ID: <573329.patch.6ea503351faf@nixpkgs.nixlore.dev>
In-Reply-To: <573329@nixpkgs.nixlore.dev>
References: <573329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573329/commits/6ea503351faf48b8c7e4a5e46a0c30ff4c8337c5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openjpeg/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openjpeg/package.nix b/pkgs/by-name/op/openjpeg/package.nix
index bce784c942d7..0ad28d2f723e 100644
--- a/pkgs/by-name/op/openjpeg/package.nix
+++ b/pkgs/by-name/op/openjpeg/package.nix
@@ -83,6 +83,8 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optional jpipLibSupport jdk;
 
+  strictDeps = true;
+
   # tests did fail on powerpc64
   doCheck = !stdenv.hostPlatform.isPower64 && stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
