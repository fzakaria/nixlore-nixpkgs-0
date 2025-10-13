From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tint2: add provenance for patch and another fix
Date: Mon, 13 Oct 2025 09:41:31 +0000
Message-ID: <451616.patch.5816f0b2de9d@nixpkgs.nixlore.dev>
In-Reply-To: <451616@nixpkgs.nixlore.dev>
References: <451616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451616/commits/5816f0b2de9d706bf89f5a2c910676d8558f9e8c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tint2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ti/tint2/package.nix b/pkgs/by-name/ti/tint2/package.nix
index 0090f98026bf..976badf097d8 100644
--- a/pkgs/by-name/ti/tint2/package.nix
+++ b/pkgs/by-name/ti/tint2/package.nix
@@ -44,6 +44,7 @@ stdenv.mkDerivation rec {
       url = "https://gitlab.com/nick87720z/tint2/uploads/7de4501a4fa4fffa5ba8bb0fa3d19f78/glib.patch";
       hash = "sha256-K547KYlRkVl1s2THi3ZCRuM447EFJwTqUEBjKQnV8Sc=";
     })
+    # https://gitlab.com/nick87720z/tint2/-/merge_requests/4
     ./fix-cmake-version.patch
   ];
 
@@ -81,6 +82,7 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     # Add missing dependency on libm
+    # https://gitlab.com/nick87720z/tint2/-/merge_requests/3
     substituteInPlace src/tint2conf/CMakeLists.txt \
       --replace-fail "RSVG_LIBRARIES} )" "RSVG_LIBRARIES} m)"
 
