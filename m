From: "Wim de With" <wf@dewith.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.prometheus-exporters.lnd: fix race condition in post start
Date: Fri, 15 May 2026 11:12:16 +0000
Message-ID: <520400.patch.89b91ea6e3e3@nixpkgs.nixlore.dev>
In-Reply-To: <520400@nixpkgs.nixlore.dev>
References: <520400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520400/commits/89b91ea6e3e3b85c8da6afedd4bfb11851b2b6ce
X-GitHub-Login: wfdewith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lnd service does not write the TLS certificates immediately, which
causes the curl command in the post start script to fail.
---
 nixos/tests/prometheus-exporters.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 952bc1da58e4..ed6bf66404a8 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -815,6 +815,7 @@ let
           };
           # initialize wallet, creates macaroon needed by exporter
           systemd.services.lnd.postStart = ''
+            until [ -f /var/lib/lnd/tls.cert ]; do sleep 1; done
             ${pkgs.curl}/bin/curl \
               --retry 20 \
               --retry-delay 1 \
