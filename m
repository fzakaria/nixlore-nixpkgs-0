From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hickory-dns: Enable systemd and prometheus-metrics features
Date: Sun, 19 Apr 2026 21:58:25 +0000
Message-ID: <511575.patch.a08c086e2bd4@nixpkgs.nixlore.dev>
In-Reply-To: <511575@nixpkgs.nixlore.dev>
References: <511575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511575/commits/a08c086e2bd43fadc7611b311013a429c5362dc4
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hickory-dns/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/hi/hickory-dns/package.nix b/pkgs/by-name/hi/hickory-dns/package.nix
index af2aa2003423..2b644d31ea3b 100644
--- a/pkgs/by-name/hi/hickory-dns/package.nix
+++ b/pkgs/by-name/hi/hickory-dns/package.nix
@@ -25,12 +25,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "dnssec-ring"
     "h3-ring"
     "https-ring"
+    "prometheus-metrics"
     "quic-ring"
     "recursor"
     "rustls-platform-verifier"
+    "systemd"
     "tls-ring"
   ];
 
+  # prometheus-metrics adds a required `metrics_label` method to ZoneHandler,
+  # but the integration test impls don't provide it, so exclude it from tests
+  # https://github.com/hickory-dns/hickory-dns/pull/3599
+  checkFeatures = lib.subtractLists [ "prometheus-metrics" ] finalAttrs.buildFeatures;
+
   # skip tests that need network or public resolvers
   checkFlags = [
     "--skip=client::tests::async_client"
