From: "BenZuckier" <ben.zuckier@anterior.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreoffice: check writeable dir for dbus address fallback
Date: Mon, 26 Oct 2026 18:13:23 +0000
Message-ID: <579324.patch.ce91dba115ae@nixpkgs.nixlore.dev>
In-Reply-To: <579324@nixpkgs.nixlore.dev>
References: <579324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579324/commits/ce91dba115ae3411661204ce0b014b9092ef3542
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2c0ebe772c494c9063eeb06af6d975d5afae22c5)
---
 pkgs/applications/office/libreoffice/wrapper.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/office/libreoffice/wrapper.nix b/pkgs/applications/office/libreoffice/wrapper.nix
index 165482e3bf16..447e86780597 100644
--- a/pkgs/applications/office/libreoffice/wrapper.nix
+++ b/pkgs/applications/office/libreoffice/wrapper.nix
@@ -100,7 +100,12 @@ let
       (lib.escapeShellArg ''
         if ! ( test -n "$DBUS_SESSION_BUS_ADDRESS" ); then
             dbus_tmp_dir="/run/user/$(id -u)/libreoffice-dbus"
-            if ! test -d "$dbus_tmp_dir" && test -d "/run"; then
+            # Sometimes /run exists but is not writeable, (like when running in
+            # a linux builder on darwin) giving
+            # `mkdir: cannot create directory '/run/user': Permission denied`
+            # instead of going to the next fallback.  Ensure we test with `-w`
+            # and not `-d`.
+            if ! test -d "$dbus_tmp_dir" && test -w "/run"; then
                     mkdir -p "$dbus_tmp_dir"
             fi
             if ! test -d "$dbus_tmp_dir"; then
