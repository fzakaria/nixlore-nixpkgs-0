From: =?utf-8?b?4Y6g4Y6hLiDQhc+1cmfPtSDRtGljdG9y?= <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] acme-proxy: 0.5.0 -> 0.6.0
Date: Sun, 04 Oct 2026 01:34:36 +0000
Message-ID: <570017.patch.473c5a556ba4@nixpkgs.nixlore.dev>
In-Reply-To: <570017@nixpkgs.nixlore.dev>
References: <570017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570017/commits/473c5a556ba454e570e794a54e32fad0eb8fb3b4
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notable upstream changes (see upstream CHANGELOG):
- Cargo workspace restructure; nine library crates under crates/.
- ACME finalize, challenge validation, order revoke, and revocation move
  into the durable job queue (processing + Retry-After), per RFC 8555.
- Optional PostgreSQL backend (database.url scheme selector) beside SQLite.
- acme-proxy serve --role acme,admin,worker for split deployments; all-in-one
  serve remains the default.
- /metrics serves OpenMetrics 1.0.0 with latency histograms and a role label.
- pkcs#11 (hsm feature) still requires pkgs.by-name.cr.cryptoki; override
  via buildFeatures once that lands, as before.
---
 pkgs/by-name/ac/acme-proxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ac/acme-proxy/package.nix b/pkgs/by-name/ac/acme-proxy/package.nix
index e6c9c8314088..a5af774392c5 100644
--- a/pkgs/by-name/ac/acme-proxy/package.nix
+++ b/pkgs/by-name/ac/acme-proxy/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "acme-proxy";
-  version = "0.5.0";
+  version = "0.6.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "acme-proxy";
     repo = "acme-proxy";
     tag = finalAttrs.version;
-    hash = "sha256-fcDMuDQDA71Pmy3GD0oUL9PVWUgO0LtWm5fES2ht/2k=";
+    hash = "sha256-gSA312ktr1/kcSD7jGsLqcUGQsczyFOx1y5REZIvNYk=";
   };
 
-  cargoHash = "sha256-FZs90u65DlOkDebAKQtaD2htH+7VmFtA+UYLU0q4EMc=";
+  cargoHash = "sha256-VcWcUvu405tGtyEGwSimE1pIih8bR2IHq5wcIILYsok=";
 
   nativeBuildInputs = [ installShellFiles ];
 
