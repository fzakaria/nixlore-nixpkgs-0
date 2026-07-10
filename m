From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] rPackages.bigrquerystorage: fix dependencies
Date: Fri, 10 Jul 2026 20:14:03 +0000
Message-ID: <540492.patch.770bf4850bc2@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/770bf4850bc25143f1f0da442cd04f046d29667c
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 2bc72842d525..f956b321bcbb 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1232,6 +1232,10 @@ let
     bbl = with pkgs; [ gsl ];
     bgx = [ pkgs.boost ];
     bigmemory = lib.optionals stdenv.hostPlatform.isLinux [ pkgs.libuuid.dev ];
+    bigrquerystorage = with pkgs; [
+      grpc
+      protobuf
+    ];
     bigsnpr = [ pkgs.zlib.dev ];
     bio3d = with pkgs; [ zlib.dev ];
     bioacoustics = [ pkgs.fftw ];
