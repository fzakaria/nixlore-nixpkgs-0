From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] discourse: redirect logging to journald
Date: Thu, 29 Oct 2026 17:51:19 +0000
Message-ID: <580608.patch.1639aeb2ebc9@nixpkgs.nixlore.dev>
In-Reply-To: <580608@nixpkgs.nixlore.dev>
References: <580608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580608/commits/1639aeb2ebc9293e96bb8222df5649c4a276438f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This turns over Discourse logs to journald's lifecycle management and
also makes them visible in tests.
---
 pkgs/servers/web-apps/discourse/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
index 8e722f352c3f..1d7fed9b6ab6 100644
--- a/pkgs/servers/web-apps/discourse/default.nix
+++ b/pkgs/servers/web-apps/discourse/default.nix
@@ -101,6 +101,7 @@ let
   runtimeEnv = {
     HOME = "/run/discourse/home";
     RAILS_ENV = "production";
+    RAILS_LOG_TO_STDOUT = "1";
     UNICORN_LISTENER = "/run/discourse/sockets/unicorn.sock";
   };
 
