From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spdlog: enable strictDeps
Date: Fri, 06 Nov 2026 17:05:47 +0000
Message-ID: <584089.patch.d5af43b39daa@nixpkgs.nixlore.dev>
In-Reply-To: <584089@nixpkgs.nixlore.dev>
References: <584089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584089/commits/d5af43b39daa6bf865c302ee2aa101ea0a98d940
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spdlog/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sp/spdlog/package.nix b/pkgs/by-name/sp/spdlog/package.nix
index c25ad11767cd..551b26257a5b 100644
--- a/pkgs/by-name/sp/spdlog/package.nix
+++ b/pkgs/by-name/sp/spdlog/package.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ catch2_3 ];
   propagatedBuildInputs = [ fmt ];
 
+  strictDeps = true;
+
   cmakeFlags = [
     (lib.cmakeBool "SPDLOG_BUILD_SHARED" (!staticBuild))
     (lib.cmakeBool "SPDLOG_BUILD_STATIC" staticBuild)
