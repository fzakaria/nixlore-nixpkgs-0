From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] macism: ensure the build respects deployment target
Date: Tue, 08 Dec 2026 15:45:12 +0000
Message-ID: <599387.patch.3c8e5916df8a@nixpkgs.nixlore.dev>
In-Reply-To: <599387@nixpkgs.nixlore.dev>
References: <599387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599387/commits/3c8e5916df8a103cc25244c303802b9a8ed51180
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (Claude Opus 5.5)
(cherry picked from commit 277da3d83333d01008f6838f34e6ba5db0c8d358)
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
 
