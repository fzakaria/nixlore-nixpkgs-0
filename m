From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.blocky: rename deprecated config options
Date: Mon, 02 Feb 2026 22:14:25 +0000
Message-ID: <486393.patch.c5f64ee20bc3@nixpkgs.nixlore.dev>
In-Reply-To: <486393@nixpkgs.nixlore.dev>
References: <486393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486393/commits/c5f64ee20bc39554193f841f4f2252efd7b4c181
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f92ea7cf54d3abae4e92e3f8bd8ed109fd8bccc5)
---
 nixos/tests/blocky.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/blocky.nix b/nixos/tests/blocky.nix
index a75a210b1581..99ba6bf8b719 100644
--- a/nixos/tests/blocky.nix
+++ b/nixos/tests/blocky.nix
@@ -15,15 +15,17 @@
                 "printer.lan" = "192.168.178.3,2001:0db8:85a3:08d3:1319:8a2e:0370:7344";
               };
             };
-            upstream = {
+            upstreams.groups = {
               default = [
                 "8.8.8.8"
                 "1.1.1.1"
               ];
             };
-            port = 53;
-            httpPort = 5000;
-            logLevel = "info";
+            ports = {
+              dns = 53;
+              http = 5000;
+            };
+            log.level = "info";
           };
         };
       };
