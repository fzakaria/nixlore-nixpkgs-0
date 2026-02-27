From: "Guilherme Fontes" <48162143+gui-wf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xdg/mime: auto-set defaults for URL scheme handlers
Date: Fri, 27 Feb 2026 15:48:50 +0000
Message-ID: <494847.patch.b2a0f6df5775@nixpkgs.nixlore.dev>
In-Reply-To: <494847@nixpkgs.nixlore.dev>
References: <494847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494847/commits/b2a0f6df57751b1e50dde3aa97dae0ffb528ba20
X-GitHub-Login: gui-wf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some desktop environments (notably GNOME) require an explicit default
in mimeapps.list to resolve URL scheme handlers. Having the handler
declared only in mimeinfo.cache (via the .desktop file's MimeType
field and update-desktop-database) is not sufficient. This causes
browser-to-app authentication flows that rely on custom URL schemes
(e.g. OAuth redirects via slack://) to fail silently.

After running update-desktop-database, parse the generated
mimeinfo.cache for x-scheme-handler/* entries. When exactly one
application is registered for a given scheme, auto-set it as the
default in $out/share/applications/mimeapps.list.

These distribution-level defaults are overridden by both
xdg.mime.defaultApplications (/etc/xdg/mimeapps.list) and
user-level configuration (~/.config/mimeapps.list), per the XDG
MIME Applications specification lookup order.

Fixes: https://github.com/NixOS/nixpkgs/issues/301893
---
 nixos/modules/config/xdg/mime.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/nixos/modules/config/xdg/mime.nix b/nixos/modules/config/xdg/mime.nix
index 79955a03ef2f..545704516b76 100644
--- a/nixos/modules/config/xdg/mime.nix
+++ b/nixos/modules/config/xdg/mime.nix
@@ -138,6 +138,32 @@ in
 
       if [ -w $out/share/applications ]; then
           ${pkgs.buildPackages.desktop-file-utils}/bin/update-desktop-database $out/share/applications
+
+          # Auto-set defaults for URL scheme handlers that have exactly one
+          # registered handler. Some desktop environments (notably GNOME) need
+          # an explicit default in mimeapps.list to resolve URL scheme handlers;
+          # having the handler declared only in mimeinfo.cache is not sufficient.
+          # Without this, browser-to-app authentication flows that rely on
+          # custom URL schemes (e.g. OAuth redirects via slack://) fail.
+          # See: https://github.com/NixOS/nixpkgs/issues/301893
+          #
+          # These defaults are installed at distribution-level priority
+          # ($XDG_DATA_DIRS/applications/mimeapps.list) and are overridden by
+          # entries in xdg.mime.defaultApplications (/etc/xdg/mimeapps.list)
+          # and user-level configuration (~/.config/mimeapps.list).
+          if [ -f $out/share/applications/mimeinfo.cache ]; then
+              scheme_handler_defaults=""
+              while IFS='=' read -r mime apps; do
+                  handler_count=$(printf '%s' "$apps" | tr ';' '\n' | grep -c . || true)
+                  if [ "$handler_count" -eq 1 ]; then
+                      handler=$(printf '%s' "$apps" | sed 's/;*$//')
+                      scheme_handler_defaults="''${scheme_handler_defaults}$mime=$handler"$'\n'
+                  fi
+              done < <(grep '^x-scheme-handler/' $out/share/applications/mimeinfo.cache || true)
+              if [ -n "$scheme_handler_defaults" ]; then
+                  printf '[Default Applications]\n%s' "$scheme_handler_defaults" > $out/share/applications/mimeapps.list
+              fi
+          fi
       fi
     '';
   };
