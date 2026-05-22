From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] x3270: enable parallel builds
Date: Fri, 22 May 2026 13:47:39 +0000
Message-ID: <523045.patch.8ee70d796fc4@nixpkgs.nixlore.dev>
In-Reply-To: <523045@nixpkgs.nixlore.dev>
References: <523045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523045/commits/8ee70d796fc432cddc10985eabe34f96b6f8980a
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/x3/x3270/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/x3/x3270/package.nix b/pkgs/by-name/x3/x3270/package.nix
index 50d615ded7ab..051f408d4260 100644
--- a/pkgs/by-name/x3/x3270/package.nix
+++ b/pkgs/by-name/x3/x3270/package.nix
@@ -50,6 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-tcl3270"
   ];
 
+  enableParallelBuilding = true;
+
   preBuild = ''
     if [ -n "$SOURCE_DATE_EPOCH" ]; then
       export SOURCE_DATE_EPOCH="$(date -u -d "@$SOURCE_DATE_EPOCH" '+%a %b %d %H:%M:%S UTC %Y')"
