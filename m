From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/56] fluxer-server: bring packages into top-level
Date: Wed, 14 Oct 2026 17:10:54 +0000
Message-ID: <574069.patch.795c08865f60@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/795c08865f60a80b04e9e8ce5cbfaad5ea3b8e60
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/default.nix | 24 ++++++++++++------------
 pkgs/top-level/all-packages.nix          | 14 +++++++++++++-
 2 files changed, 25 insertions(+), 13 deletions(-)

diff --git a/pkgs/servers/web-apps/fluxer/default.nix b/pkgs/servers/web-apps/fluxer/default.nix
index f1f66247d8a5..b31b26256d52 100644
--- a/pkgs/servers/web-apps/fluxer/default.nix
+++ b/pkgs/servers/web-apps/fluxer/default.nix
@@ -15,16 +15,16 @@ let
   };
 in
 {
-  admin = callPackage ./admin.nix { inherit fluxerHashes; };
-  api = callPackage ./api.nix { inherit fluxerHashes; };
-  app-proxy = callPackage ./app-proxy.nix { inherit fluxerHashes; };
-  gateway = callPackage ./gateway.nix { inherit fluxerHashes; };
-  gifs = callPackage ./gifs.nix { inherit fluxerHashes; };
-  media-proxy = callPackage ./media-proxy.nix { inherit fluxerHashes; };
-  messages = callPackage ./messages.nix { inherit fluxerHashes; };
-  push = callPackage ./push.nix { inherit fluxerHashes; };
-  snowflakes = callPackage ./snowflakes.nix { inherit fluxerHashes; };
-  static = callPackage ./static.nix { inherit fluxerHashes; };
-  unfurl = callPackage ./unfurl.nix { inherit fluxerHashes; };
-  users = callPackage ./users.nix { inherit fluxerHashes; };
+  fluxer-admin = callPackage ./admin.nix { inherit fluxerHashes; };
+  fluxer-api = callPackage ./api.nix { inherit fluxerHashes; };
+  fluxer-app-proxy = callPackage ./app-proxy.nix { inherit fluxerHashes; };
+  fluxer-gateway = callPackage ./gateway.nix { inherit fluxerHashes; };
+  fluxer-gifs = callPackage ./gifs.nix { inherit fluxerHashes; };
+  fluxer-media-proxy = callPackage ./media-proxy.nix { inherit fluxerHashes; };
+  fluxer-messages = callPackage ./messages.nix { inherit fluxerHashes; };
+  fluxer-push = callPackage ./push.nix { inherit fluxerHashes; };
+  fluxer-snowflakes = callPackage ./snowflakes.nix { inherit fluxerHashes; };
+  fluxer-static = callPackage ./static.nix { inherit fluxerHashes; };
+  fluxer-unfurl = callPackage ./unfurl.nix { inherit fluxerHashes; };
+  fluxer-users = callPackage ./users.nix { inherit fluxerHashes; };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1fae157c2455..22cb0b2a7123 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6855,7 +6855,19 @@ with pkgs;
   freshrss = callPackage ../servers/web-apps/freshrss { };
   freshrss-extensions = recurseIntoAttrs (callPackage ../servers/web-apps/freshrss/extensions { });
 
-  fluxer-server = callPackage ../servers/web-apps/fluxer { };
+  inherit (callPackage ../servers/web-apps/fluxer { })
+    fluxer-admin
+    fluxer-api
+    fluxer-app-proxy
+    fluxer-gateway
+    fluxer-gifs
+    fluxer-media-proxy
+    fluxer-messages
+    fluxer-push
+    fluxer-snowflakes
+    fluxer-static
+    fluxer-unfurl
+    fluxer-users;
 
   grafanaPlugins = recurseIntoAttrs (callPackages ../servers/monitoring/grafana/plugins { });
 
