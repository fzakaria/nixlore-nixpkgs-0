From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild-ng: raise exceptions in --debug mode
Date: Wed, 04 Feb 2026 22:19:50 +0000
Message-ID: <487059.patch.e479ad7d816c@nixpkgs.nixlore.dev>
In-Reply-To: <487059@nixpkgs.nixlore.dev>
References: <487059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487059/commits/e479ad7d816cde7336086b6a309d889ab449f407
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will give a better error output (e.g., colorized).
---
 .../by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index aeae7b435523..d8775b29299b 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -387,9 +387,7 @@ def main() -> None:
 
 def _handle_called_process_error(ex: CalledProcessError) -> None:
     if logger.isEnabledFor(logging.DEBUG):
-        import traceback
-
-        traceback.print_exception(ex)
+        raise ex
     else:
         import shlex
 
