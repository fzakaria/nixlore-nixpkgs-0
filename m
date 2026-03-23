From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] nixos-rebuild-ng: fix Ctrl+D exit code
Date: Mon, 23 Mar 2026 08:09:00 +0000
Message-ID: <502472.patch.f76e188c2a8d@nixpkgs.nixlore.dev>
In-Reply-To: <502472@nixpkgs.nixlore.dev>
References: <502472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502472/commits/f76e188c2a8d39132717726979045544aeb3d928
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eb95d74011dfcf9f51cb934cefa8d2933defe918)
---
 .../by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index c65f84560cea..199d6151a496 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -350,9 +350,11 @@ def main() -> None:
 
     try:
         execute(sys.argv)
+    except KeyboardInterrupt:
+        sys.exit(130)
     except CalledProcessError as ex:
         sys.exit(_handle_called_process_error(ex))
-    except (Exception, KeyboardInterrupt) as ex:
+    except Exception as ex:
         if logger.isEnabledFor(logging.DEBUG):
             raise
         else:
