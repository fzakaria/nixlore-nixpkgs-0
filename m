From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] lowdown: move dlls to bin/
Date: Tue, 30 Sep 2025 16:25:14 +0000
Message-ID: <447520.patch.aa2d3208cf84@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/aa2d3208cf84f562f277ee36eb787e3ebcc65240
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
