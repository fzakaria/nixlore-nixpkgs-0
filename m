From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pihole-ftl: fix build
Date: Fri, 08 May 2026 15:58:48 +0000
Message-ID: <518117.patch.271780af9830@nixpkgs.nixlore.dev>
In-Reply-To: <518117@nixpkgs.nixlore.dev>
References: <518117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518117/commits/271780af9830f9eb679c36ff696a6ae1dfa0b660
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #495341

(cherry picked from commit 6f0445b7cec8cddd24fd3d10f3c322b334d2b5bf)
---
 .../pi/pihole-ftl/disable-redirect-root.patch | 45 -------------------
 pkgs/by-name/pi/pihole-ftl/package.nix        | 10 -----
 2 files changed, 55 deletions(-)
 delete mode 100644 pkgs/by-name/pi/pihole-ftl/disable-redirect-root.patch

diff --git a/pkgs/by-name/pi/pihole-ftl/disable-redirect-root.patch b/pkgs/by-name/pi/pihole-ftl/disable-redirect-root.patch
deleted file mode 100644
index e2e1b96b8bdc..000000000000
--- a/pkgs/by-name/pi/pihole-ftl/disable-redirect-root.patch
+++ /dev/null
@@ -1,45 +0,0 @@
-From 14311f18ae9427a0baa1e0cb67198580d9d2dc69 Mon Sep 17 00:00:00 2001
-From: averyvigolo <avery@averyv.me>
-Date: Sun, 24 Aug 2025 18:35:37 +0100
-Subject: [PATCH] Only use redirect_root_handler if webhome is set (fixes
- #2518)
-
-This fixes an infinite redirect on the home page when authentication is enabled.
-The redirects are caused by XHR calls to the API, which receive a 401 response, and
-the error handlers simply reload the page.
-
-If webhome is not set, the default request handler should be used to properly
-handle authentication. So, conditionally enable redirect_root_handler, if
-webhome is not empty or `/`. This fixes the problem, as there's an immediate
-redirect to /login, before any XHR calls.
-
-Remove the initial fix in https://github.com/pi-hole/FTL/pull/2521, as it is no
-longer necessary. That fix involved checking in redirect_root_handler, if the
-redirect destination is the same as the request URI.
-
-Signed-off-by: averyvigolo <avery@averyv.me>
----
- src/webserver/webserver.c | 15 ++++++++-------
- 1 file changed, 8 insertions(+), 7 deletions(-)
-
-diff --git a/src/webserver/webserver.c b/src/webserver/webserver.c
-index e0999d230..c3e32a35c 100644
---- a/src/webserver/webserver.c
-+++ b/src/webserver/webserver.c
-@@ -720,7 +714,14 @@ void http_init(void)
- 	// prefix should be stripped away by the reverse proxy
- 	mg_set_request_handler(ctx, "/api", api_handler, NULL);
- 
--	mg_set_request_handler(ctx, "/$", redirect_root_handler, NULL);
-+	if(strcmp(prefix_webhome, "/") == 0 || strlen(prefix_webhome) == 0)
-+	{
-+		log_debug(DEBUG_API, "Not redirecting root since webhome is '%s'",
-+			  prefix_webhome);
-+	} else {
-+		// Redirect requests to / to the webhome path.
-+		mg_set_request_handler(ctx, "/$", redirect_root_handler, NULL);
-+	}
- 
- 	if(strcmp(config.webserver.paths.webhome.v.s, "/") == 0 &&
- 	   config.dns.blocking.mode.v.blocking_mode == MODE_IP)
-
diff --git a/pkgs/by-name/pi/pihole-ftl/package.nix b/pkgs/by-name/pi/pihole-ftl/package.nix
index 21b9aef7bfb9..a9f75b62eadd 100644
--- a/pkgs/by-name/pi/pihole-ftl/package.nix
+++ b/pkgs/by-name/pi/pihole-ftl/package.nix
@@ -12,7 +12,6 @@
   nettle,
   readline,
   xxd,
-  iproute2,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -26,11 +25,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-OpbBd+HS/gwcWNe/6VB3glout1sifJ8o5EnKuXfyZ/o=";
   };
 
-  patches = [
-    # https://github.com/pi-hole/FTL/pull/2610: Fix authentication redirect when webhome is /
-    ./disable-redirect-root.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     xxd
@@ -63,10 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace src/api/action.c \
       --replace-fail "/usr/local/bin/pihole" "pihole" \
       --replace-fail "execv" "execvp"
-
-    substituteInPlace src/database/network-table.c \
-      --replace-fail "ip neigh show" "${lib.getExe' iproute2 "ip"} neigh show" \
-      --replace-fail "ip address show" "${lib.getExe' iproute2 "ip"} address show"
   '';
 
   installPhase = ''
