From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixosTests.prometheus-exporters.bind: check bind_up metric
Date: Thu, 12 Feb 2026 00:20:23 +0000
Message-ID: <489588.patch.f9e4559b7738@nixpkgs.nixlore.dev>
In-Reply-To: <489588@nixpkgs.nixlore.dev>
References: <489588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489588/commits/f9e4559b773822abfa1c3a8decc9377144aa3bb2
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check for 'bind_up 1' instead of 'bind_query_recursions_total 0'.

The bind_query_recursions_total metric is only emitted when there have
been recursive queries. In a fresh BIND instance with no traffic, this
counter doesn't exist. The bind_up metric reliably indicates that the
exporter successfully connected to BIND's statistics channel.
---
 nixos/tests/prometheus-exporters.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 6383f1b54cfd..3f8d5fa61110 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -108,7 +108,7 @@ let
           wait_for_unit("prometheus-bind-exporter.service")
           wait_for_open_port(9119)
           succeed(
-              "curl -sSf http://localhost:9119/metrics | grep 'bind_query_recursions_total 0'"
+              "curl -sSf http://localhost:9119/metrics | grep 'bind_up 1'"
           )
         '';
       };
