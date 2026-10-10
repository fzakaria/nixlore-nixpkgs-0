From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/nar-serve: pass `domain` to the service
Date: Sat, 10 Oct 2026 20:30:08 +0000
Message-ID: <572590.patch.910cc8821cc2@nixpkgs.nixlore.dev>
In-Reply-To: <572590@nixpkgs.nixlore.dev>
References: <572590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572590/commits/910cc8821cc2be10ccdcfc3887d58a7d01f58c54
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module declared `domain`, but it never gave `DOMAIN` to the unit, thus
the option did nothing. With it set, nar-serve maps `*.<domain>` to a router
that reads the store hash from the sub-domain.

Assisted-by: Claude:claude-fable-5-1
Claude-Session: https://claude.ai/code/session_01UtSRxzsgQhNzbA1i1AR8Qk
(cherry picked from commit 01263be25d0fcdfecea763f09636a038fc1efc35)
---
 nixos/modules/services/networking/nar-serve.nix | 1 +
 nixos/tests/nar-serve.nix                       | 6 ++++++
 2 files changed, 7 insertions(+)

diff --git a/nixos/modules/services/networking/nar-serve.nix b/nixos/modules/services/networking/nar-serve.nix
index 9982e75e68a7..33bb692b5de8 100644
--- a/nixos/modules/services/networking/nar-serve.nix
+++ b/nixos/modules/services/networking/nar-serve.nix
@@ -64,6 +64,7 @@ in
 
       environment.PORT = toString cfg.port;
       environment.NAR_CACHE_URL = cfg.cacheURL;
+      environment.DOMAIN = cfg.domain;
 
       serviceConfig = {
         Restart = "always";
diff --git a/nixos/tests/nar-serve.nix b/nixos/tests/nar-serve.nix
index d05d3f136251..867c8538b9f7 100644
--- a/nixos/tests/nar-serve.nix
+++ b/nixos/tests/nar-serve.nix
@@ -15,6 +15,7 @@
           # Connect to the localhost nginx instead of the default
           # https://cache.nixos.org
           cacheURL = "http://localhost/";
+          domain = "example.com";
         };
         environment.systemPackages = [
           pkgs.hello
@@ -45,5 +46,10 @@
     server.succeed(
         "curl -o hello -f http://localhost:8383/nix/store/{}/bin/hello".format(drvHash)
     )
+
+    # `domain` serves the same content under <store-hash>.<domain>
+    server.succeed(
+        'curl -o hello-subdomain -f -H "Host: {}.example.com" http://localhost:8383/bin/hello'.format(drvHash)
+    )
   '';
 }
