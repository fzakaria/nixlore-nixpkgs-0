From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libreqos: use system libbpf and set to x86_64-linux only
Date: Thu, 12 Nov 2026 19:21:08 +0000
Message-ID: <587324.patch.81d435b6e69a@nixpkgs.nixlore.dev>
In-Reply-To: <587324@nixpkgs.nixlore.dev>
References: <587324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587324/commits/81d435b6e69a1adab428e246244eb5a58eb39ab8
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libreqos/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libreqos/package.nix b/pkgs/by-name/li/libreqos/package.nix
index 212751243d31..f0e4adbb7d7c 100644
--- a/pkgs/by-name/li/libreqos/package.nix
+++ b/pkgs/by-name/li/libreqos/package.nix
@@ -96,6 +96,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-quiet 'Command::new("tc")' 'Command::new("${lib.getExe' iproute2 "tc"}")' \
       --replace-quiet 'Command::new("dot")' 'Command::new("${lib.getExe' graphviz "dot"}")'
     shopt -u globstar
+
+    # link system libbpf
+    substituteInPlace lqos_sys/Cargo.toml \
+      --replace-fail 'libbpf-sys = "1"' 'libbpf-sys = { version = "1", default-features = false }'
   '';
 
   # upstream pins an exact esbuild version and download on mismatch
@@ -180,6 +184,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = [ lib.maintainers.stepbrobd ];
     teams = [ lib.teams.ngi ];
     mainProgram = "lqosd";
-    platforms = lib.platforms.linux;
+    platforms = [ "x86_64-linux" ];
   };
 })
