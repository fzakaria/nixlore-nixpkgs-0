From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] minimal-bootstrap: trim gzip-static output
Date: Fri, 22 May 2026 02:57:13 +0000
Message-ID: <522894.patch.022df297033c@nixpkgs.nixlore.dev>
In-Reply-To: <522894@nixpkgs.nixlore.dev>
References: <522894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522894/commits/022df297033c8b5f01e918d116e2083a2a2f4233
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove installed info and man pages. The stage0 bootstrap path only needs the static gzip binary.

Size impact against upstream/staging:

- gzip-static closure: 0.249 MiB -> 0.175 MiB (-0.073 MiB)

Assisted-by: codex with gpt-5.5-high
---
 pkgs/os-specific/linux/minimal-bootstrap/gzip/static.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gzip/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/gzip/static.nix
index 5697ce229934..f449fdcd3609 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gzip/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gzip/static.nix
@@ -77,4 +77,5 @@ bash.runCommand "${pname}-${version}"
 
     # Install
     make -j $NIX_BUILD_CORES bin_SCRIPTS= install-strip
+    rm -rf $out/share
   ''
