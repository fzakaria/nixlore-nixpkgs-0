From: "melvyn" <melvyn2@dnsense.pub>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seafile-client: bump minimum CMake version with `substituteInPlace`
Date: Fri, 10 Oct 2025 19:18:43 +0000
Message-ID: <450764.patch.aecc8216c1e1@nixpkgs.nixlore.dev>
In-Reply-To: <450764@nixpkgs.nixlore.dev>
References: <450764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450764/commits/aecc8216c1e1db441f8c06e2e1b356980dff1d32
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream does not plan to update soon:
https://github.com/haiwen/seafile-client/issues/1615
---
 pkgs/by-name/se/seafile-client/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/se/seafile-client/package.nix b/pkgs/by-name/se/seafile-client/package.nix
index 5176360e215b..ad7d29ff1629 100644
--- a/pkgs/by-name/se/seafile-client/package.nix
+++ b/pkgs/by-name/se/seafile-client/package.nix
@@ -33,6 +33,12 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      'CMAKE_MINIMUM_REQUIRED(VERSION 2.8.9)' \
+      'CMAKE_MINIMUM_REQUIRED(VERSION 3.10)'
+  '';
+
   nativeBuildInputs = [
     libuuid
     pkg-config
