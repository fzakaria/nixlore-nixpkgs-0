From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/25] nixos-rebuild-ng: fix Ctrl+D exit code
Date: Mon, 09 Feb 2026 12:39:14 +0000
Message-ID: <488714.patch.eb95d74011df@nixpkgs.nixlore.dev>
In-Reply-To: <488714@nixpkgs.nixlore.dev>
References: <488714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488714/commits/eb95d74011dfcf9f51cb934cefa8d2933defe918
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index e1a5de0ac21b..ad0f45b3971b 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -376,9 +376,11 @@ def main() -> None:
 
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
