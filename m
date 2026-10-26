From: "Kan-Ru Chen" <kanru@kanru.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windows.mingw_w64*: build winpthreads with mingw_w64_headers
Date: Mon, 26 Oct 2026 13:01:26 +0000
Message-ID: <579210.patch.09db5b1a79b2@nixpkgs.nixlore.dev>
In-Reply-To: <579210@nixpkgs.nixlore.dev>
References: <579210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579210/commits/09db5b1a79b2b3419dcc22649a5580bec2667abc
X-GitHub-Login: kanru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

windres needs the winver.h header from mingw_w64_headers
---
 pkgs/os-specific/windows/mingw-w64/pthreads.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/windows/mingw-w64/pthreads.nix b/pkgs/os-specific/windows/mingw-w64/pthreads.nix
index 4e3961c407d0..b4cfa618520a 100644
--- a/pkgs/os-specific/windows/mingw-w64/pthreads.nix
+++ b/pkgs/os-specific/windows/mingw-w64/pthreads.nix
@@ -13,6 +13,10 @@ stdenv.mkDerivation {
 
   configureFlags = [ (lib.enableFeature withStatic "static") ];
 
+  buildInputs = [
+    mingw_w64_headers
+  ];
+
   preConfigure = ''
     cd mingw-w64-libraries/winpthreads
   '';
