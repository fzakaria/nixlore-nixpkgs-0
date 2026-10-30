From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vector: specify plaintext transport in integration tests
Date: Fri, 30 Oct 2026 03:35:18 +0000
Message-ID: <580798.patch.3916ddb4f2d0@nixpkgs.nixlore.dev>
In-Reply-To: <580798@nixpkgs.nixlore.dev>
References: <580798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580798/commits/3916ddb4f2d0a857572830162fd65d1212da756f
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes in 0.61.0

Assisted-By: OpenAI GPT-6.1 Sol low in omp/18.14.0
---
 nixos/tests/vector/caddy-clickhouse.nix    | 2 +-
 nixos/tests/vector/dnstap.nix              | 4 ++--
 nixos/tests/vector/journald-clickhouse.nix | 2 +-
 nixos/tests/vector/nginx-clickhouse.nix    | 2 +-
 4 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/vector/caddy-clickhouse.nix b/nixos/tests/vector/caddy-clickhouse.nix
index c1b478f3648c..c3c2c17fcc1c 100644
--- a/nixos/tests/vector/caddy-clickhouse.nix
+++ b/nixos/tests/vector/caddy-clickhouse.nix
@@ -66,7 +66,7 @@
               vector_sink = {
                 type = "vector";
                 inputs = [ "caddy_logs_timestamp" ];
-                address = "clickhouse:6000";
+                address = "http://clickhouse:6000";
               };
             };
           };
diff --git a/nixos/tests/vector/dnstap.nix b/nixos/tests/vector/dnstap.nix
index 4b8c61006aa6..34428da11843 100644
--- a/nixos/tests/vector/dnstap.nix
+++ b/nixos/tests/vector/dnstap.nix
@@ -92,7 +92,7 @@ in
               vector_dnstap_sink = {
                 type = "vector";
                 inputs = [ "dnstap" ];
-                address = "clickhouse:6000";
+                address = "http://clickhouse:6000";
               };
             };
           };
@@ -186,7 +186,7 @@ in
               vector_dnstap_sink = {
                 type = "vector";
                 inputs = [ "dnstap" ];
-                address = "clickhouse:6000";
+                address = "http://clickhouse:6000";
               };
             };
           };
diff --git a/nixos/tests/vector/journald-clickhouse.nix b/nixos/tests/vector/journald-clickhouse.nix
index 640fdf947ab3..bf0b963fc458 100644
--- a/nixos/tests/vector/journald-clickhouse.nix
+++ b/nixos/tests/vector/journald-clickhouse.nix
@@ -142,7 +142,7 @@ in
               vector_sink = {
                 type = "vector";
                 inputs = [ "journald_remap" ];
-                address = "clickhouse:6000";
+                address = "http://clickhouse:6000";
               };
             };
           };
diff --git a/nixos/tests/vector/nginx-clickhouse.nix b/nixos/tests/vector/nginx-clickhouse.nix
index 38dc0c7991c9..9105945f6e0e 100644
--- a/nixos/tests/vector/nginx-clickhouse.nix
+++ b/nixos/tests/vector/nginx-clickhouse.nix
@@ -64,7 +64,7 @@
               vector_sink = {
                 type = "vector";
                 inputs = [ "nginx_logs" ];
-                address = "clickhouse:6000";
+                address = "http://clickhouse:6000";
               };
             };
           };
