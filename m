From: "Matt Moriarity" <matt@mattmoriarity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nut: hardcode systemd service type support
Date: Wed, 10 Jun 2026 03:16:09 +0000
Message-ID: <530197.patch.0e22cbe2d7e2@nixpkgs.nixlore.dev>
In-Reply-To: <530197@nixpkgs.nixlore.dev>
References: <530197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530197/commits/0e22cbe2d7e22c940c9169c9e8f6ade91aa72f97
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd-analyze verify` does not work in the build sandbox, as it has
a permission error trying to create `/run/systemd`. we know our systemd
is modern enough to support these service types, so just skip the check
and enable them.

this affects the generated systemd units in the package, but does not
affect the units created by the `power.ups` NixOS module.
---
 pkgs/by-name/nu/nut/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/nu/nut/package.nix b/pkgs/by-name/nu/nut/package.nix
index d203a3e12292..1be7f82305a6 100644
--- a/pkgs/by-name/nu/nut/package.nix
+++ b/pkgs/by-name/nu/nut/package.nix
@@ -136,6 +136,16 @@ stdenv.mkDerivation (finalAttrs: {
     "sbin"
   ];
 
+  postPatch = ''
+    substituteInPlace configure.ac \
+      --replace-fail \
+        SYSTEMD_SUPPORTS_DAEMON_TYPE_NOTIFY=no \
+        SYSTEMD_SUPPORTS_DAEMON_TYPE_NOTIFY=yes \
+      --replace-fail \
+        SYSTEMD_SUPPORTS_DAEMON_TYPE_NOTIFY_RELOAD=no \
+        SYSTEMD_SUPPORTS_DAEMON_TYPE_NOTIFY_RELOAD=yes
+  '';
+
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace $out/lib/systemd/system-shutdown/nutshutdown \
       --replace /bin/sed "${gnused}/bin/sed" \
