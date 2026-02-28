From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lowdown: move dlls to bin/ on cygwin
Date: Sat, 28 Feb 2026 23:19:44 +0000
Message-ID: <495345.patch.32c131e9f860@nixpkgs.nixlore.dev>
In-Reply-To: <495345@nixpkgs.nixlore.dev>
References: <495345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495345/commits/32c131e9f8608201be5bd353887de33ce9675ad3
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lowdown/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/lo/lowdown/package.nix b/pkgs/by-name/lo/lowdown/package.nix
index 684ca14b0cd9..d74416a0cba6 100644
--- a/pkgs/by-name/lo/lowdown/package.nix
+++ b/pkgs/by-name/lo/lowdown/package.nix
@@ -92,6 +92,12 @@ stdenv.mkDerivation rec {
     "install_static"
   ];
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isCygwin ''
+    mkdir -p "$lib"/bin
+    mv "$lib"/lib/*.dll "$lib"/bin/
+    chmod +x "$lib"/bin/*.dll
+  '';
+
   doInstallCheck = !stdenv.hostPlatform.isDarwin || !enableDarwinSandbox;
   installCheckPhase = ''
     runHook preInstallCheck
