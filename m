From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libphonenumber: propagate boost
Date: Thu, 09 Oct 2025 20:46:14 +0000
Message-ID: <450440.patch.476c191dd90c@nixpkgs.nixlore.dev>
In-Reply-To: <450440@nixpkgs.nixlore.dev>
References: <450440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450440/commits/476c191dd90c28788b7a1652f2351ac571e67789
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise things that use cmake fail to find it.
---
 pkgs/by-name/li/libphonenumber/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libphonenumber/package.nix b/pkgs/by-name/li/libphonenumber/package.nix
index bbaf268282bd..6fed03109a4f 100644
--- a/pkgs/by-name/li/libphonenumber/package.nix
+++ b/pkgs/by-name/li/libphonenumber/package.nix
@@ -42,8 +42,9 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     icu
     protobuf
-  ]
-  ++ lib.optionals enableTests [
+  ];
+
+  propagatedBuildInputs = lib.optionals enableTests [
     boost
   ];
 
