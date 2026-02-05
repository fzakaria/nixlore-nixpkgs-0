From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] minimal-bootstrap.gnutar-musl: fix missing script permissions
Date: Thu, 05 Feb 2026 19:40:07 +0000
Message-ID: <487398.patch.1304f2288d8d@nixpkgs.nixlore.dev>
In-Reply-To: <487398@nixpkgs.nixlore.dev>
References: <487398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487398/commits/1304f2288d8dc04c23f062d4ba34abb779232a4f
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bootstrap `untar` tool does not preserve file permissions, causing the `missing` script to lack execute permission.
This makes `make` fail when it tries to invoke `automake` through `missing`.
---
 pkgs/os-specific/linux/minimal-bootstrap/gnutar/musl.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnutar/musl.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnutar/musl.nix
index d450cf1ef92a..a8d235671571 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnutar/musl.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnutar/musl.nix
@@ -46,6 +46,9 @@ bash.runCommand "${pname}-${version}"
     rm tar.tar
     cd tar-${version}
 
+    # untar does not preserve permissions
+    chmod +x missing configure
+
     # Configure
     export CC="tcc -B ${tinycc.libs}/lib"
     export LD=tcc
