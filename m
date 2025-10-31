From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! libpq: mark as insecure
Date: Fri, 31 Oct 2025 09:52:12 +0000
Message-ID: <457197.patch.768eb2973d9f@nixpkgs.nixlore.dev>
In-Reply-To: <457197@nixpkgs.nixlore.dev>
References: <457197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457197/commits/768eb2973d9ffd20a369f10d3354aff960bee2fa
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d34c6d13fcf7..8c37fefe7097 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10312,7 +10312,9 @@ with pkgs;
   postgresql18Packages = recurseIntoAttrs postgresql_18.pkgs;
 
   postgres-websockets = haskellPackages.postgres-websockets.bin;
-  postgrest = haskellPackages.postgrest.bin;
+  postgrest = haskellPackages.postgrest.overrideAttrs {
+    pname = "postgrest-modified";
+  };
 
   prom2json = callPackage ../servers/monitoring/prometheus/prom2json.nix { };
   prometheus-alertmanager = callPackage ../servers/monitoring/prometheus/alertmanager.nix { };
