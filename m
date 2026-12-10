From: "Alexander A. Klimov" <alexander.klimov@icinga.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icinga2: fix Livestatus
Date: Thu, 10 Dec 2026 15:40:54 +0000
Message-ID: <600380.patch.6d5fcf8e6862@nixpkgs.nixlore.dev>
In-Reply-To: <600380@nixpkgs.nixlore.dev>
References: <600380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600380/commits/6d5fcf8e6862ccc090a32eaacdbd7c7743b8fe0e
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extend no-var-directories.patch to Livestatus,
so that package builds with `withLivestatus = true;` now.
---
 pkgs/by-name/ic/icinga2/no-var-directories.patch | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ic/icinga2/no-var-directories.patch b/pkgs/by-name/ic/icinga2/no-var-directories.patch
index 108493a7f831..2c76bd9169af 100644
--- a/pkgs/by-name/ic/icinga2/no-var-directories.patch
+++ b/pkgs/by-name/ic/icinga2/no-var-directories.patch
@@ -68,3 +68,14 @@ index 1438626..d882ae2 100644
 -install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_INITRUNDIR}/cmd\")")
 -
  set(CPACK_NSIS_EXTRA_INSTALL_COMMANDS "${CPACK_NSIS_EXTRA_INSTALL_COMMANDS}" PARENT_SCOPE)
+diff --git a/lib/livestatus/CMakeLists.txt b/lib/livestatus/CMakeLists.txt
+index 3d8e3b2..d5e3e53 100644
+--- a/lib/livestatus/CMakeLists.txt
++++ b/lib/livestatus/CMakeLists.txt
+@@ -61,6 +61,4 @@ install_if_not_exists(
+   ${ICINGA2_CONFIGDIR}/features-available
+ )
+ 
+-install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_INITRUNDIR}/cmd\")")
+-
+ set(CPACK_NSIS_EXTRA_INSTALL_COMMANDS "${CPACK_NSIS_EXTRA_INSTALL_COMMANDS}" PARENT_SCOPE)
