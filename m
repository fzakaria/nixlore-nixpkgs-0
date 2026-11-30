From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] macism: ensure the build respects deployment target
Date: Mon, 30 Nov 2026 08:05:14 +0000
Message-ID: <595455.patch.277da3d83333@nixpkgs.nixlore.dev>
In-Reply-To: <595455@nixpkgs.nixlore.dev>
References: <595455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595455/commits/277da3d83333d01008f6838f34e6ba5db0c8d358
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (Claude Opus 5.5)
---
 pkgs/by-name/ma/macism/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ma/macism/package.nix b/pkgs/by-name/ma/macism/package.nix
index e192d64bc4af..e9156ed21d7e 100644
--- a/pkgs/by-name/ma/macism/package.nix
+++ b/pkgs/by-name/ma/macism/package.nix
@@ -33,6 +33,11 @@ stdenv.mkDerivation (finalAttrs: {
     swift
   ];
 
+  # Without `-target`, `swiftc` targets the build machine's version of macOS instead of the deployment target
+  preBuild = ''
+    makeFlagsArray+=(SWIFTC="swiftc -target ${stdenv.hostPlatform.swift.triple}")
+  '';
+
   installPhase = ''
     runHook preInstall
 
