From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/56] fluxer-api: extract pnpm hash
Date: Wed, 14 Oct 2026 17:10:49 +0000
Message-ID: <574069.patch.d9378554d492@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/d9378554d4928bdd44509083fb180014f9ada885
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/api.nix         | 13 +++++++++----
 pkgs/servers/web-apps/fluxer/versioning.json |  1 +
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/web-apps/fluxer/api.nix b/pkgs/servers/web-apps/fluxer/api.nix
index ae6ddd6b21c0..5a6447d15c31 100644
--- a/pkgs/servers/web-apps/fluxer/api.nix
+++ b/pkgs/servers/web-apps/fluxer/api.nix
@@ -35,13 +35,18 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
+  pnpmWorkspaces = [ "fluxer_api..." ];
+
   pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs) pname version src;
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-B4V0odz6wbmjspaxQ+1Af3TvXR9b6lvwo5LtNs31M8I=";
-
-    pnpmWorkspaces = [ "fluxer_api" ];
+    hash = versioning.apiPnpmHash;
   };
 
   buildPhase = ''
diff --git a/pkgs/servers/web-apps/fluxer/versioning.json b/pkgs/servers/web-apps/fluxer/versioning.json
index 34145b269b75..4e9c9180218e 100644
--- a/pkgs/servers/web-apps/fluxer/versioning.json
+++ b/pkgs/servers/web-apps/fluxer/versioning.json
@@ -8,5 +8,6 @@
     "guildMemberListNifHash": "sha256-lECOMdkbdWAeL829MrWPWGQI44P+4VMnLIp9Jd+xJJo=",
     "pushMarkdownPlaintextHash": "sha256-9HDcMd1qfIOJPIw6D9bLR4rSfbz8Zv/wz9zQe3PoZjM=",
     "appproxyPnpmHash": "sha256-vn4Mkzgh0b+xTbqQDwqGBe1RHQTHyA4YQXEUmUhD2/M=",
+    "apiPnpmHash": "sha256-AWmFV3j9+IqtHPihudl5EcSDvHddlDsy7fqQijBi3qk=",
     "rebarHash": "sha256-rGSvSCUjH+BedJga2Kq2B7diDT5M68l2xmp9hbDD5xI="
 }
\ No newline at end of file
