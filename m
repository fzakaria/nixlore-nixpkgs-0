From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/nar-serve: pass `domain` to the service
Date: Sat, 19 Sep 2026 08:12:30 +0000
Message-ID: <564819.patch.01263be25d0f@nixpkgs.nixlore.dev>
In-Reply-To: <564819@nixpkgs.nixlore.dev>
References: <564819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564819/commits/01263be25d0fcdfecea763f09636a038fc1efc35
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module declared `domain`, but it never gave `DOMAIN` to the unit, thus
the option did nothing. With it set, nar-serve maps `*.<domain>` to a router
that reads the store hash from the sub-domain.

Assisted-by: Claude:claude-fable-5-1
Claude-Session: https://claude.ai/code/session_01UtSRxzsgQhNzbA1i1AR8Qk
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 nixos/modules/services/networking/nar-serve.nix   | 1 +
 nixos/tests/nar-serve.nix                         | 6 ++++++
 3 files changed, 9 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 26a2ab83da50..bc86f56df1e9 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -323,6 +323,8 @@
 
 - `services.harmonia` gained [`gc`](#opt-services.harmonia.gc.enable) options that run `harmonia-gc`, a faster reimplementation of `nix-collect-garbage`, either on demand via `harmonia-gc.service` or on a timer with `services.harmonia.gc.automatic` as an alternative to `nix.gc.automatic`.
 
+- `services.nar-serve.domain` now applies. The option was declared, but the service never got it, thus it did nothing. With it set, nar-serve serves each store path under its own sub-domain.
+
 - `komodo` has been updated to the v2 release line (2.x). See the [upstream v1 → v2 upgrade guide](https://github.com/moghtech/komodo/releases/tag/v2.0.0).
 
 - `temporal` has been updated to the 1.31 release line. Always consult the [upstream upgrade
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
index dadf44ce771c..ec9d6f3cfaad 100644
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
@@ -47,5 +48,10 @@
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
