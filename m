From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeAutostartItem: only use sed on `Exec` key
Date: Sun, 14 Jun 2026 02:12:49 +0000
Message-ID: <531535.patch.72a2c77772f1@nixpkgs.nixlore.dev>
In-Reply-To: <531535@nixpkgs.nixlore.dev>
References: <531535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531535/commits/72a2c77772f1d20622a18f8b1a64d7161c28bb73
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix cases when using `makeStartupItem` and it's `prependExtraArgs` or
`appendExtraArgs` option with a desktop file having a `TryExec` key.

The `TryExec` key must either be an absolute path to the binary or the
binary name (if present in $PATH). When using either of the two options
above, the `TryExec` key will be modified to have the flags as it's
content, which is invalid and will break the desktop file.

The change to the sed command makes it so only lines starting with
`Exec` are changed, ignoring `TryExec` and preventing the issue from
happening.

Link to the FDO specification:
https://specifications.freedesktop.org/desktop-entry/latest/recognized-keys.html
---
 pkgs/build-support/make-startupitem/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/make-startupitem/default.nix b/pkgs/build-support/make-startupitem/default.nix
index 03677355b8d6..b1294a43a0f8 100644
--- a/pkgs/build-support/make-startupitem/default.nix
+++ b/pkgs/build-support/make-startupitem/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
       target=${name}.desktop
       cp ${package}/share/applications/${srcPrefix}${name}.desktop $target
       ${lib.optionalString (prependExtraArgs != [ ] || appendExtraArgs != [ ]) ''
-        sed -i -r "s/(Exec=)([^ \n]*) *(.*)/\1\2 ${prependArgs}\3${appendArgs}/" $target
+        sed -i -r "s/^(Exec=)([^ \n]*) *(.*)/\1\2 ${prependArgs}\3${appendArgs}/" $target
       ''}
       chmod +rw $target
       echo "X-KDE-autostart-phase=${phase}" >> $target
