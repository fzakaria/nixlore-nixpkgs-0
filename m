From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/prometheus-exporters/ping: fix config format
Date: Tue, 08 Sep 2026 09:57:05 +0000
Message-ID: <561217.patch.342f17ec0bc5@nixpkgs.nixlore.dev>
In-Reply-To: <561217@nixpkgs.nixlore.dev>
References: <561217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561217/commits/342f17ec0bc51002385d30a90f7a86c99d5d1df2
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configuration format was updated in v1.2.0

See https://github.com/czerwonk/ping_exporter/releases/tag/v1.2.0
---
 nixos/tests/prometheus-exporters.nix | 27 +++++++++++----------------
 1 file changed, 11 insertions(+), 16 deletions(-)

diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 1fd10192a3e6..c76f167e6136 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -1403,27 +1403,22 @@ let
           settings = {
             targets = [
               {
-                "localhost" = {
-                  alias = "local machine";
-                  env = "prod";
-                  type = "domain";
-                };
+                host = "localhost";
+                alias = "local machine";
+                env = "prod";
+                type = "domain";
               }
               {
-                "127.0.0.1" = {
-                  alias = "local machine";
-                  type = "v4";
-                };
-              }
-              {
-                "::1" = {
-                  alias = "local machine";
-                  type = "v6";
-                };
+                host = "127.0.0.1";
+                alias = "local machine";
+                type = "v4";
               }
               {
-                "google.com" = { };
+                host = "::1";
+                alias = "local machine";
+                type = "v6";
               }
+              "google.com"
             ];
             dns = { };
             ping = {
