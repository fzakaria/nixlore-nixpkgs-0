From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/47] nixos-rebuild-ng: do not set log level in services
Date: Wed, 29 Oct 2025 14:30:32 +0000
Message-ID: <456736.patch.0cbfaa93ec95@nixpkgs.nixlore.dev>
In-Reply-To: <456736@nixpkgs.nixlore.dev>
References: <456736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456736/commits/0cbfaa93ec95c52f3c1a9020c2278d53d33e668f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already set in __init__.py, so this was overwriting the log
level.
---
 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
index 72168c0499ae..2d46c417580d 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
@@ -16,7 +16,6 @@ NIXOS_REBUILD_ATTR: Final = "config.system.build.nixos-rebuild"
 NIXOS_REBUILD_REEXEC_ENV: Final = "_NIXOS_REBUILD_REEXEC"
 
 logger: Final = logging.getLogger(__name__)
-logger.setLevel(logging.INFO)
 
 
 def reexec(
