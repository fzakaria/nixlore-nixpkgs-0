From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libsndfile: enable strictDeps
Date: Sat, 17 Oct 2026 19:44:38 +0000
Message-ID: <575374.patch.9c0c09b8fac0@nixpkgs.nixlore.dev>
In-Reply-To: <575374@nixpkgs.nixlore.dev>
References: <575374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575374/commits/9c0c09b8fac09734d327f9305f9b1ba9f4bfdef8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsndfile/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libsndfile/package.nix b/pkgs/by-name/li/libsndfile/package.nix
index 9fadf930ba0e..a3c4947367a7 100644
--- a/pkgs/by-name/li/libsndfile/package.nix
+++ b/pkgs/by-name/li/libsndfile/package.nix
@@ -61,6 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
 
+  strictDeps = true;
+
   enableParallelBuilding = true;
 
   outputs = [
