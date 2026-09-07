From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libsoup_3: enable strictDeps
Date: Mon, 07 Sep 2026 22:43:12 +0000
Message-ID: <561067.patch.59391f774ddc@nixpkgs.nixlore.dev>
In-Reply-To: <561067@nixpkgs.nixlore.dev>
References: <561067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561067/commits/59391f774ddca746b6a4bdcab5cd8f81c598d299
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsoup_3/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libsoup_3/package.nix b/pkgs/by-name/li/libsoup_3/package.nix
index 30a203e84343..7e77196bd4c4 100644
--- a/pkgs/by-name/li/libsoup_3/package.nix
+++ b/pkgs/by-name/li/libsoup_3/package.nix
@@ -148,6 +148,8 @@ stdenv.mkDerivation rec {
     glib
   ];
 
+  strictDeps = true;
+
   mesonFlags = [
     "-Dtls_check=false" # glib-networking is a runtime dependency, not a compile-time dependency
     "-Dgssapi=disabled"
