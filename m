From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libaom: patch includedir output in pkg-config file
Date: Tue, 03 Feb 2026 17:08:29 +0000
Message-ID: <486611.patch.9ef54eab206e@nixpkgs.nixlore.dev>
In-Reply-To: <486611@nixpkgs.nixlore.dev>
References: <486611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486611/commits/9ef54eab206e4f3e1ae00f9fdb4e4ca36b0b183e
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/li/libaom/outputs.patch | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libaom/outputs.patch b/pkgs/by-name/li/libaom/outputs.patch
index 7b34338403f2..685334deba9f 100644
--- a/pkgs/by-name/li/libaom/outputs.patch
+++ b/pkgs/by-name/li/libaom/outputs.patch
@@ -46,7 +46,7 @@ index e8fff2e77..b8a73aad4 100644
                    "CONFIG_MULTITHREAD")
  
  foreach(arg ${REQUIRED_ARGS})
-@@ -35,15 +35,15 @@ else()
+@@ -35,16 +35,16 @@ else()
  endif()
  
  # Write pkg-config info.
@@ -63,7 +63,9 @@ index e8fff2e77..b8a73aad4 100644
  file(WRITE "${pkgconfig_file}" "# libaom pkg-config.\n")
  file(APPEND "${pkgconfig_file}" "prefix=${prefix}\n")
 -file(APPEND "${pkgconfig_file}" "exec_prefix=\${prefix}\n")
+-file(APPEND "${pkgconfig_file}" "includedir=\${prefix}/${includedir}\n")
 +file(APPEND "${pkgconfig_file}" "exec_prefix=${exec_prefix}\n")
- file(APPEND "${pkgconfig_file}" "includedir=\${prefix}/${includedir}\n")
++file(APPEND "${pkgconfig_file}" "includedir=${CMAKE_INSTALL_FULL_INCLUDEDIR}\n")
  file(APPEND "${pkgconfig_file}" "libdir=\${exec_prefix}/${libdir}\n\n")
  file(APPEND "${pkgconfig_file}" "Name: ${pkg_name}\n")
+ file(
