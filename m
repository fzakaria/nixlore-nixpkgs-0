From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libsysprof-capture: enable structuredAttrs
Date: Fri, 21 Aug 2026 15:01:33 +0000
Message-ID: <555089.patch.21ea9e31341a@nixpkgs.nixlore.dev>
In-Reply-To: <555089@nixpkgs.nixlore.dev>
References: <555089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555089/commits/21ea9e31341a743fc59d7b871c6c82f3a00d2cad
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/profiling/sysprof/capture.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/profiling/sysprof/capture.nix b/pkgs/development/tools/profiling/sysprof/capture.nix
index ce69267128dd..4b56197d88c0 100644
--- a/pkgs/development/tools/profiling/sysprof/capture.nix
+++ b/pkgs/development/tools/profiling/sysprof/capture.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation {
     "-Ddebuginfod=disabled"
   ];
 
+  __structuredAttrs = true;
+
   meta = sysprof.meta // {
     description = "Static library for Sysprof capture data generation";
     license = lib.licenses.bsd2Patent;
