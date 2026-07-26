From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sonic-server: 1.4.9 -> 1.7.4
Date: Sun, 26 Jul 2026 12:48:04 +0000
Message-ID: <545941.patch.c3635d0058ae@nixpkgs.nixlore.dev>
In-Reply-To: <545941@nixpkgs.nixlore.dev>
References: <545941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545941/commits/c3635d0058ae65c393bab594eb9f64b022e6b513
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonic-server/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/so/sonic-server/package.nix b/pkgs/by-name/so/sonic-server/package.nix
index 6a3ec64fff4e..c13d08129ac2 100644
--- a/pkgs/by-name/so/sonic-server/package.nix
+++ b/pkgs/by-name/so/sonic-server/package.nix
@@ -11,33 +11,29 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "sonic-server";
-  version = "1.4.9";
+  version = "1.7.4";
 
   src = fetchFromGitHub {
     owner = "valeriansaliou";
     repo = "sonic";
     tag = "v${version}";
-    hash = "sha256-PTujR3ciLRvbpiqStNMx3W5fkUdW2dsGmCj/iFRTKJM=";
+    hash = "sha256-T+t9zEOUZ/5yBG1M4sok+jXh9qiIeL1Rq8Dj7ppa3uk=";
   };
 
-  cargoHash = "sha256-RO4wY7FMwczZeR4GOxA3mwfBJZKPToOJJKGZb48yHJA=";
+  cargoHash = "sha256-dmmwklL+KTSgJzWPcKUmILA3fpZe4lW1Xq4plTtHf/o=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
   ];
 
   postPatch = ''
-    substituteInPlace src/main.rs \
+    substituteInPlace server/src/main.rs \
       --replace-fail "./config.cfg" "$out/etc/sonic/config.cfg"
   '';
 
-  # Fix GCC 15 compatibility
-  # error: unknown type name 'uint32_t'
-  env.CXXFLAGS = "-include cstdint";
-
   postInstall = ''
     install -Dm444 -t $out/etc/sonic config.cfg
-    install -Dm444 -t $out/lib/systemd/system debian/sonic.service
+    install -Dm444 -t $out/lib/systemd/system packaging/debian/sonic.service
 
     substituteInPlace $out/lib/systemd/system/sonic.service \
       --replace-fail /usr/bin/sonic $out/bin/sonic \
