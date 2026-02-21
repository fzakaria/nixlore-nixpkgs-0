From: =?utf-8?q?L=C6=B0=C6=A1ng_Vi=E1=BB=87t_Ho=C3=A0ng?= <tcm4095@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcap_ng: fix hardcoded executable path
Date: Sat, 21 Feb 2026 15:24:05 +0000
Message-ID: <492806.patch.779195f114d3@nixpkgs.nixlore.dev>
In-Reply-To: <492806@nixpkgs.nixlore.dev>
References: <492806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492806/commits/779195f114d3da4ea420234bbc8699b258976da7
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`captest` tries to call itself with `/usr/bin/captest`. Correct the
path.
---
 pkgs/by-name/li/libcap_ng/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libcap_ng/package.nix b/pkgs/by-name/li/libcap_ng/package.nix
index da302c3cf49b..6662d8c99c3f 100644
--- a/pkgs/by-name/li/libcap_ng/package.nix
+++ b/pkgs/by-name/li/libcap_ng/package.nix
@@ -22,6 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
   # NEWS needs to exist or else the build fails
   postPatch = ''
     touch NEWS
+    substituteInPlace utils/captest.c \
+      --replace-fail /usr/bin/captest ${placeholder "out"}/bin/captest
   '';
 
   strictDeps = true;
