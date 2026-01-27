From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus: add libcap_ng for libaudit support
Date: Tue, 27 Jan 2026 19:56:01 +0000
Message-ID: <484488.patch.8b12135314e8@nixpkgs.nixlore.dev>
In-Reply-To: <484488@nixpkgs.nixlore.dev>
References: <484488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484488/commits/8b12135314e873438725e2a9eb0c6b0b018d0d86
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dbus meson.build requires both libaudit and libcap-ng when libaudit
support is enabled:

    have_libaudit = libaudit_ok and cap_ng_ok

While the audit package itself depends on libcap_ng, that dependency
doesn't make libcap_ng available in dbus's build environment. Adding it
explicitly fixes the build failure:

    Library cap-ng found: NO
    meson.build:556:8: ERROR: Problem encountered: libaudit support
    requested but not found
---
 pkgs/by-name/db/dbus/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/db/dbus/package.nix b/pkgs/by-name/db/dbus/package.nix
index 4efedb9106fe..4c840ff27f6a 100644
--- a/pkgs/by-name/db/dbus/package.nix
+++ b/pkgs/by-name/db/dbus/package.nix
@@ -7,6 +7,7 @@
   enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
   systemdMinimal,
   audit,
+  libcap_ng,
   libapparmor,
   dbus,
   docbook_xml_dtd_44,
@@ -81,6 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     audit
     libapparmor
+    libcap_ng
   ];
   # ToDo: optional selinux?
 
