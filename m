From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vamp-plugin-sdk: enable strictDeps
Date: Thu, 26 Nov 2026 17:17:29 +0000
Message-ID: <593725.patch.749fc982e518@nixpkgs.nixlore.dev>
In-Reply-To: <593725@nixpkgs.nixlore.dev>
References: <593725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593725/commits/749fc982e5181014d339977170c18e697aa4dcca
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vamp-plugin-sdk/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/va/vamp-plugin-sdk/package.nix b/pkgs/by-name/va/vamp-plugin-sdk/package.nix
index 12505f1b42e9..4c7fbd0517df 100644
--- a/pkgs/by-name/va/vamp-plugin-sdk/package.nix
+++ b/pkgs/by-name/va/vamp-plugin-sdk/package.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ libsndfile ];
 
+  strictDeps = true;
+
   # build is susceptible to race conditions: https://github.com/vamp-plugins/vamp-plugin-sdk/issues/12
   enableParallelBuilding = false;
   makeFlags = [
