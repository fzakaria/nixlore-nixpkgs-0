From: "FlyingWombat" <FlyingWombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avm: init at 1.0.0
Date: Tue, 02 Jun 2026 19:04:35 +0000
Message-ID: <526548.rc3343738724@nixpkgs.nixlore.dev>
In-Reply-To: <526548.patch.aaad7f797d95@nixpkgs.nixlore.dev>
References: <526548@nixpkgs.nixlore.dev> <526548.patch.aaad7f797d95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526548#discussion_r3343738724
X-GitHub-Login: FlyingWombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avm/package.nix b/pkgs/by-name/av/avm/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    python3
> +    yasm
> +  ];
> +
> +  propagatedBuildInputs = lib.optional enableVmaf libvmaf;
> +  cmakeFlags = lib.optional enableVmaf (lib.cmakeFeature "CONFIG_TUNE_VMAF" "1");
> +
> +  postInstall = ''

The postInstall script means cmake isn't patched correctly. Instead modify `cmake/avm_install.cmake`.

I also wrote a derivation for avm, but you beat me to it :)

You could add this patch to `patches`, which also includes the edits you made to pkg_config.cmake:
```patch
diff --git a/cmake/avm_install.cmake b/cmake/avm_install.cmake
index 4e83055ef..921a3b427 100644
--- a/cmake/avm_install.cmake
+++ b/cmake/avm_install.cmake
@@ -89,16 +89,16 @@ macro(setup_avm_install_targets)
     # Setup the install rules.
     install(
       FILES ${AVM_INSTALL_INCS}
-      DESTINATION "${CMAKE_INSTALL_PREFIX}/${CMAKE_INSTALL_INCLUDEDIR}/avm")
+      DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/avm")
     install(
       FILES "${AVM_PKG_CONFIG_FILE}"
-      DESTINATION "${CMAKE_INSTALL_PREFIX}/${CMAKE_INSTALL_LIBDIR}/pkgconfig")
+      DESTINATION "${CMAKE_INSTALL_LIBDIR}/pkgconfig")
     install(TARGETS ${AVM_INSTALL_LIBS}
-            DESTINATION "${CMAKE_INSTALL_PREFIX}/${CMAKE_INSTALL_LIBDIR}")
+            DESTINATION "${CMAKE_INSTALL_LIBDIR}")
 
     if(ENABLE_EXAMPLES)
       install(TARGETS ${AVM_INSTALL_BINS}
-              DESTINATION "${CMAKE_INSTALL_PREFIX}/${CMAKE_INSTALL_BINDIR}")
+              DESTINATION "${CMAKE_INSTALL_BINDIR}")
     endif()
   endif()
 endmacro()
diff --git a/cmake/pkg_config.cmake b/cmake/pkg_config.cmake
index 5f6f44602..e165bcd68 100644
--- a/cmake/pkg_config.cmake
+++ b/cmake/pkg_config.cmake
@@ -50,8 +50,8 @@ string(TOLOWER ${CMAKE_PROJECT_NAME} pkg_name)
 file(WRITE "${pkgconfig_file}" "# libavm pkg-config.\n")
 file(APPEND "${pkgconfig_file}" "prefix=${prefix}\n")
 file(APPEND "${pkgconfig_file}" "exec_prefix=\${prefix}\n")
-file(APPEND "${pkgconfig_file}" "includedir=\${prefix}/${includedir}\n")
-file(APPEND "${pkgconfig_file}" "libdir=\${exec_prefix}/${libdir}\n\n")
+file(APPEND "${pkgconfig_file}" "includedir=${includedir}\n")
+file(APPEND "${pkgconfig_file}" "libdir=${libdir}\n\n")
 file(APPEND "${pkgconfig_file}" "Name: ${pkg_name}\n")
 file(
   APPEND "${pkgconfig_file}"

```
