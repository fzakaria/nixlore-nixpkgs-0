From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libixion: explicitly specify boost location
Date: Thu, 17 Jul 2025 09:31:28 +0000
Message-ID: <426045.patch.fe2138b5f8b3@nixpkgs.nixlore.dev>
In-Reply-To: <426045@nixpkgs.nixlore.dev>
References: <426045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426045/commits/fe2138b5f8b34506f186595fcb16a95169997478
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libixion/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libixion/package.nix b/pkgs/by-name/li/libixion/package.nix
index d921b8fe8653..6f47fae8e763 100644
--- a/pkgs/by-name/li/libixion/package.nix
+++ b/pkgs/by-name/li/libixion/package.nix
@@ -32,6 +32,10 @@ stdenv.mkDerivation rec {
     python3
   ];
 
+  configureFlags = [
+    "--with-boost=${boost.dev}"
+  ];
+
   meta = with lib; {
     description = "General purpose formula parser, interpreter, formula cell dependency tracker and spreadsheet document model backend all in one package";
     homepage = "https://gitlab.com/ixion/ixion";
