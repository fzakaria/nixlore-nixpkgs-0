From: "Luna" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pkgs/top-level/release.nix: add jobs for packages rebuilt by enableRocm
Date: Sun, 28 Sep 2025 19:34:14 +0000
Message-ID: <446976.patch.cc36645c2820@nixpkgs.nixlore.dev>
In-Reply-To: <446976@nixpkgs.nixlore.dev>
References: <446976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446976/commits/cc36645c2820a600b19c3862ca8779fa2af19854
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index ff45ccee7bce..6670f5380045 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -399,6 +399,8 @@ let
 
         # Fails CI in its current state
         ocamlPackages = { };
+
+        pkgsRocm = pkgs.rocmPackages.meta.release-packagePlatforms;
       };
       mapTestOn-packages = if attrNamesOnly then packageJobs else mapTestOn packageJobs;
     in
