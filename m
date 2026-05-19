From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbox: fix openbox specific autostart mechanism
Date: Tue, 19 May 2026 23:31:07 +0000
Message-ID: <522103.patch.23e58db71221@nixpkgs.nixlore.dev>
In-Reply-To: <522103@nixpkgs.nixlore.dev>
References: <522103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522103/commits/23e58db712211d93c8f3566ef2a6f63c3b3b2159
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbox/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/openbox/package.nix b/pkgs/by-name/op/openbox/package.nix
index eb82b79eaa8f..b97a3d11a314 100644
--- a/pkgs/by-name/op/openbox/package.nix
+++ b/pkgs/by-name/op/openbox/package.nix
@@ -93,6 +93,9 @@ stdenv.mkDerivation (finalAttrs: {
     wrapProgram "$out/bin/openbox-gnome-session" --prefix XDG_DATA_DIRS : "$out/share"
     wrapProgram "$out/bin/openbox-kde-session" --prefix XDG_DATA_DIRS : "$out/share"
     wrapPythonProgramsIn "$out/libexec" "$out ''${pythonPath[*]}"
+
+    substituteInPlace "$out/libexec/openbox-autostart" \
+      --replace-fail "$out/etc/xdg/openbox/autostart" "/etc/xdg/openbox/autostart"
   '';
 
   doInstallCheck = true;
