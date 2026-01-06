From: "qdlmcfresh" <qdlmcfresh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mstpd: fix build with GCC 15
Date: Tue, 06 Jan 2026 17:00:02 +0000
Message-ID: <477495.patch.6f129bd2cc41@nixpkgs.nixlore.dev>
In-Reply-To: <477495@nixpkgs.nixlore.dev>
References: <477495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477495/commits/6f129bd2cc41b164025fe031f2c09e6df5c89237
X-GitHub-Login: qdlmcfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/mstpd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ms/mstpd/package.nix b/pkgs/by-name/ms/mstpd/package.nix
index 1dd6c8600653..01be837af2ab 100644
--- a/pkgs/by-name/ms/mstpd/package.nix
+++ b/pkgs/by-name/ms/mstpd/package.nix
@@ -34,6 +34,8 @@ stdenv.mkDerivation rec {
     "--libexecdir=$(out)/lib"
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   meta = with lib; {
     description = "Multiple Spanning Tree Protocol daemon";
     homepage = "https://github.com/mstpd/mstpd";
