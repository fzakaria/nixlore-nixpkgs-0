From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knossosnet: fix intermittent build failure
Date: Mon, 16 Feb 2026 13:57:11 +0000
Message-ID: <491045.patch.a1ea8ad5e426@nixpkgs.nixlore.dev>
In-Reply-To: <491045@nixpkgs.nixlore.dev>
References: <491045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491045/commits/a1ea8ad5e4260965104721de03db0610fc5d247f
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knossosnet/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/kn/knossosnet/package.nix b/pkgs/by-name/kn/knossosnet/package.nix
index b392df89e27b..55751fa082af 100644
--- a/pkgs/by-name/kn/knossosnet/package.nix
+++ b/pkgs/by-name/kn/knossosnet/package.nix
@@ -25,6 +25,9 @@ buildDotnetModule rec {
   nugetDeps = ./deps.json;
   executables = [ "Knossos.NET" ];
 
+  # IO errors in build due to solution building race
+  enableParallelBuilding = false;
+
   runtimeDeps = [ openal ];
 
   nativeBuildInputs = [ copyDesktopItems ];
