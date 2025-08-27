From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] valkey: add passthru.serverBin
Date: Wed, 27 Aug 2025 11:02:55 +0000
Message-ID: <437478.patch.3d24a35ef423@nixpkgs.nixlore.dev>
In-Reply-To: <437478@nixpkgs.nixlore.dev>
References: <437478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437478/commits/3d24a35ef4239577ca82d414bf4d2c6409ff0846
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valkey/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
index 1f34c513541b..acc7547ca229 100644
--- a/pkgs/by-name/va/valkey/package.nix
+++ b/pkgs/by-name/va/valkey/package.nix
@@ -116,6 +116,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postCheck
   '';
 
+  passthru.serverBin = "valkey-server";
+
   meta = with lib; {
     homepage = "https://valkey.io/";
     description = "High-performance data structure server that primarily serves key/value workloads";
