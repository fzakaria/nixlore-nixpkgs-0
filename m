From: "Wim de With" <wf@dewith.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.prometheus-exporters.varnish: fix state dir in test
Date: Fri, 15 May 2026 11:12:17 +0000
Message-ID: <520400.patch.eb7c3fbbbd87@nixpkgs.nixlore.dev>
In-Reply-To: <520400@nixpkgs.nixlore.dev>
References: <520400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520400/commits/eb7c3fbbbd8749818768fe3266a515503d76ac32
X-GitHub-Login: wfdewith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still depended on the old behavior for Varnish, as was fixed in
0640622eb1fb.
---
 nixos/tests/prometheus-exporters.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index ed6bf66404a8..7b088dc85abd 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -2052,7 +2052,7 @@ let
       {
         exporterConfig = {
           enable = true;
-          instance = "/run/varnish/varnish";
+          instance = "/var/run/varnishd";
           group = "varnish";
         };
         metricProvider = {
