From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkg-config: enable structuredAttrs
Date: Tue, 11 Aug 2026 12:17:09 +0000
Message-ID: <551474.patch.f17d8319297c@nixpkgs.nixlore.dev>
In-Reply-To: <551474@nixpkgs.nixlore.dev>
References: <551474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551474/commits/f17d8319297ccd3c51eb9f15c7ee6a6e0caa42ed
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/pkg-config-wrapper/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/pkg-config-wrapper/default.nix b/pkgs/build-support/pkg-config-wrapper/default.nix
index c18100df2acc..7ae6b0207c73 100644
--- a/pkgs/build-support/pkg-config-wrapper/default.nix
+++ b/pkgs/build-support/pkg-config-wrapper/default.nix
@@ -180,6 +180,8 @@ stdenv.mkDerivation {
       ;
   };
 
+  __structuredAttrs = true;
+
   meta =
     let
       pkg-config_ = optionalAttrs (pkg-config != null) pkg-config;
