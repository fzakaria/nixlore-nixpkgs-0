From: "Kevin Cox" <kevincox@kevincox.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gotenberg: Actually respect the `bindIP` setting
Date: Sat, 24 Jan 2026 18:08:42 +0000
Message-ID: <483417.patch.81dd33e4c44c@nixpkgs.nixlore.dev>
In-Reply-To: <483417@nixpkgs.nixlore.dev>
References: <483417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483417/commits/81dd33e4c44c3ad507628bce18a0015b8e3fff83
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT this setting was never respected, resulting in gotenberg binding to all IPs which is very unfortunate.
---
 nixos/modules/services/misc/gotenberg.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/gotenberg.nix b/nixos/modules/services/misc/gotenberg.nix
index b2515f4f2af9..eb924966b4b2 100644
--- a/nixos/modules/services/misc/gotenberg.nix
+++ b/nixos/modules/services/misc/gotenberg.nix
@@ -8,6 +8,7 @@ let
   cfg = config.services.gotenberg;
 
   args = [
+    "--api-bind-ip=${cfg.bindIP}"
     "--api-port=${toString cfg.port}"
     "--api-timeout=${cfg.timeout}"
     "--api-root-path=${cfg.rootPath}"
