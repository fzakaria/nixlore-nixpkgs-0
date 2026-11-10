From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nttcp: fix build with C23
Date: Tue, 10 Nov 2026 08:28:20 +0000
Message-ID: <585996.patch.7aaea130d0d8@nixpkgs.nixlore.dev>
In-Reply-To: <585996@nixpkgs.nixlore.dev>
References: <585996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585996/commits/7aaea130d0d849c8c011e598a5e572c09ed50b60
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/nttcp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/nt/nttcp/package.nix b/pkgs/by-name/nt/nttcp/package.nix
index 305be433de0f..58dbf0717666 100644
--- a/pkgs/by-name/nt/nttcp/package.nix
+++ b/pkgs/by-name/nt/nttcp/package.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation rec {
     ./format-security.patch
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   makeFlags = [
     "prefix=${placeholder "out"}"
   ];
