From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apngasm_2: add missing runHooks
Date: Thu, 09 Jul 2026 21:20:28 +0000
Message-ID: <540113.patch.3f0324396adc@nixpkgs.nixlore.dev>
In-Reply-To: <540113@nixpkgs.nixlore.dev>
References: <540113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540113/commits/3f0324396adcf7be4bf40711a7e72cbb32347de8
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apngasm_2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ap/apngasm_2/package.nix b/pkgs/by-name/ap/apngasm_2/package.nix
index 0435ec6236a8..1699357fc5b0 100644
--- a/pkgs/by-name/ap/apngasm_2/package.nix
+++ b/pkgs/by-name/ap/apngasm_2/package.nix
@@ -30,7 +30,9 @@ stdenv.mkDerivation rec {
   env.NIX_CFLAGS_LINK = "-lzopfli";
 
   installPhase = ''
+    runHook preInstall
     install -Dt $out/bin apngasm
+    runHook postInstall
   '';
 
   enableParallelBuilding = true;
