From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/85] kanbn: fix redirect
Date: Sun, 24 May 2026 16:40:53 +0000
Message-ID: <523674.patch.74c977f6e91c@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/74c977f6e91c9ba85cbbed83c99520957b9f2295
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/web-apps/kanbn.nix    | 58 +++++++++++++++++++++++++++----
 pkgs/by-name/ka/kanbn/package.nix | 11 ++++++
 2 files changed, 63 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/web-apps/kanbn.nix b/nixos/tests/web-apps/kanbn.nix
index 67cba0aded66..5d24f8d3aaad 100644
--- a/nixos/tests/web-apps/kanbn.nix
+++ b/nixos/tests/web-apps/kanbn.nix
@@ -2,6 +2,7 @@
 let
   port = 3000;
   host = "kanbn";
+  domain = "kanban.localhost";
 in
 {
   name = "kanbn";
@@ -10,13 +11,19 @@ in
   nodes.${host} =
     { pkgs, ... }:
     {
-      networking.firewall.allowedTCPPorts = [ port ];
+      networking.firewall.allowedTCPPorts = [
+        80
+        port
+      ];
+      # Make `kanban.localhost` resolve on the VM itself so curl can hit
+      # nginx by name (matches what an end user does in a browser).
+      networking.hosts."127.0.0.1" = [ domain ];
 
       services.kanbn = {
         enable = true;
-        host = "0.0.0.0";
+        host = "127.0.0.1";
         inherit port;
-        baseUrl = "http://${host}:${toString port}";
+        baseUrl = "http://${domain}";
         extraEnvironment = {
           # Required by better-auth; the test does not depend on the value.
           BETTER_AUTH_SECRET = "test-secret-test-secret-test-secret-32b";
@@ -26,6 +33,17 @@ in
           LOG_LEVEL = "info";
         };
       };
+
+      services.nginx = {
+        enable = true;
+        recommendedProxySettings = true;
+        virtualHosts.${domain} = {
+          locations."/" = {
+            proxyPass = "http://127.0.0.1:${toString port}";
+            proxyWebsockets = true;
+          };
+        };
+      };
     };
 
   testScript = ''
@@ -34,14 +52,42 @@ in
     ${host}.wait_for_unit("postgresql.target")
     ${host}.wait_for_unit("kanbn-migrate.service")
     ${host}.wait_for_unit("kanbn.service")
+    ${host}.wait_for_unit("nginx.service")
     ${host}.wait_for_open_port(${toString port})
+    ${host}.wait_for_open_port(80)
 
-    # The landing page should render.
+    # The landing page should render via nginx.
     ${host}.wait_until_succeeds(
-        "curl -sSf -o /dev/null http://localhost:${toString port}/",
+        "curl -sSf -o /dev/null http://${domain}/",
         timeout=120,
     )
 
+    # Regression: kanbn's middleware redirects "/" to "/login" for self-hosted
+    # installs. The redirect must respect NEXT_PUBLIC_BASE_URL and NOT leak the
+    # internal listen address (127.0.0.1:${toString port}) back to the client,
+    # i.e. the Location header must be an absolute URL anchored at the public
+    # base URL (http://${domain}/login), regardless of which Host header the
+    # client used.
+    def location_for(url):
+        headers = ${host}.succeed(f"curl -sSI {url}")
+        for line in headers.splitlines():
+            if line.lower().startswith("location:"):
+                return line.split(":", 1)[1].strip()
+        raise AssertionError(f"no Location header for {url}: {headers}")
+
+    for url in [
+        "http://${domain}/",
+        # Bypass nginx and hit the upstream directly via Host header to make
+        # sure the redirect still points at the public origin even if the
+        # client connected to the internal listener.
+        "-H 'Host: ${domain}' http://127.0.0.1:${toString port}/",
+        "http://127.0.0.1:${toString port}/",
+    ]:
+        loc = location_for(url)
+        assert loc == "http://${domain}/login", (
+            f"redirect for {url!r} does not honor NEXT_PUBLIC_BASE_URL: {loc}"
+        )
+
     # Sign up a user via better-auth and confirm we get back a session.
     payload = json.dumps({
         "email": "test@example.com",
@@ -52,7 +98,7 @@ in
         "curl -sSf -X POST "
         "-H 'Content-Type: application/json' "
         f"-d {json.dumps(payload)} "
-        "http://localhost:${toString port}/api/auth/sign-up/email"
+        "http://${domain}/api/auth/sign-up/email"
     )
     data = json.loads(resp)
     assert "user" in data, f"sign-up did not return a user: {data}"
diff --git a/pkgs/by-name/ka/kanbn/package.nix b/pkgs/by-name/ka/kanbn/package.nix
index af3eabafaf3d..99169aca57e3 100644
--- a/pkgs/by-name/ka/kanbn/package.nix
+++ b/pkgs/by-name/ka/kanbn/package.nix
@@ -30,6 +30,17 @@ stdenv.mkDerivation (finalAttrs: {
     cp ${plus-jakarta-sans}/share/fonts/truetype/PlusJakartaSans-Regular.ttf \
       apps/web/src/fonts/PlusJakartaSans.ttf
 
+    # The upstream middleware redirects "/" -> "/login" using a URL built from
+    # `request.url`, which yields a *relative* `Location` header. Browsers then
+    # resolve it against whatever host the user typed (often localhost), so a
+    # request via the public hostname can end up on localhost. Anchor the
+    # redirect on NEXT_PUBLIC_BASE_URL when it is set so we always emit an
+    # absolute URL pointing at the configured public origin.
+    substituteInPlace apps/web/src/middleware.ts \
+      --replace-fail \
+        'const loginUrl = new URL("/login", request.url);' \
+        'const loginUrl = new URL("/login", env("NEXT_PUBLIC_BASE_URL") ?? request.url);'
+
     substituteInPlace apps/web/src/pages/_app.tsx \
       --replace-fail \
         'import { Plus_Jakarta_Sans } from "next/font/google";' \
