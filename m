From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libselinux: enable strictDeps
Date: Sat, 21 Nov 2026 16:25:55 +0000
Message-ID: <591376.patch.b3c5aa4c1e51@nixpkgs.nixlore.dev>
In-Reply-To: <591376@nixpkgs.nixlore.dev>
References: <591376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591376/commits/b3c5aa4c1e517dc5ce3812d4e833590657a4474b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libselinux/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libselinux/package.nix b/pkgs/by-name/li/libselinux/package.nix
index 9615d7a588d4..abcce5514c98 100644
--- a/pkgs/by-name/li/libselinux/package.nix
+++ b/pkgs/by-name/li/libselinux/package.nix
@@ -51,6 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals enablePython [ python3 ];
 
+  strictDeps = true;
+
   # drop fortify here since package uses it by default, leading to compile error:
   # command-line>:0:0: error: "_FORTIFY_SOURCE" redefined [-Werror]
   hardeningDisable = [ "fortify" ];
