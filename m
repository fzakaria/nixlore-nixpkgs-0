From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/48] power-profiles-daemon: rely on Python environment splicing
Date: Mon, 12 Oct 2026 05:03:31 +0000
Message-ID: <573073.patch.54df512312cd@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/54df512312cda0a1eba279a038f4ea54e166f754
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/power-profiles-daemon/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/power-profiles-daemon/package.nix b/pkgs/by-name/po/power-profiles-daemon/package.nix
index 199d98831b0a..363496e1e23e 100644
--- a/pkgs/by-name/po/power-profiles-daemon/package.nix
+++ b/pkgs/by-name/po/power-profiles-daemon/package.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     gobject-introspection
     wrapGAppsNoGuiHook
     # checkInput but checked for during the configuring
-    (python3.pythonOnBuildForHost.withPackages (
+    (python3.withPackages (
       ps: with ps; [
         pygobject3
         dbus-python
