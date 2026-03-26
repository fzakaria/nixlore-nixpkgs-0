From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission_4-{mac,qt,qt5}: enable mac gui
Date: Thu, 26 Mar 2026 16:11:23 +0000
Message-ID: <500850.rc2996097815@nixpkgs.nixlore.dev>
In-Reply-To: <500850.rc2989932311@nixpkgs.nixlore.dev>
References: <500850@nixpkgs.nixlore.dev> <500850.rc2989932311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500850#discussion_r2996097815
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
> @@ -164,28 +184,43 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # basename libiconv.2.dylib into a single bundled file. libintl is linked
> +    # against Darwin libiconv's ABI (_iconv), while libpsl pulls GNU libiconv
> +    # (_libiconv) into the closure. Point libintl back at the Darwin store path
> +    # to avoid the basename collision inside the app bundle.
> +    install_name_tool \
> +      -change @rpath/libiconv.2.dylib ${libiconv}/lib/libiconv.2.dylib \
> +      $out/Applications/Transmission.app/Contents/MacOS/libintl.8.dylib
>    '';

I think we must be miscommunicating. You already patch the macOS bundle fixup logic in this PR and you’re talking about getting other issues with the things it does after further changes. I’m not talking about adjusting the logic at all, I’m talking about getting rid of the existing changes to it and dropping the logic entirely, because we don’t need it in Nix and it’s causing problems that need other adjustments:
```diff
diff --git a/pkgs/applications/networking/p2p/transmission/0001-Fix-macro.patch b/pkgs/applications/networking/p2p/transmission/0001-Fix-macro.patch
deleted file mode 100644
index 1c53873a75..0000000000
--- a/pkgs/applications/networking/p2p/transmission/0001-Fix-macro.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From d1d70226c55eba9a9f65409e58c9b32adddd4c6a Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Stanis=C5=82aw=20Pitucha?= <git@viraptor.info>
-Date: Tue, 17 Mar 2026 22:36:13 +1100
-Subject: [PATCH] Fix macro
-
----
- cmake/TrMacros.cmake | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/cmake/TrMacros.cmake b/cmake/TrMacros.cmake
-index 2efa8767c..7f97ab64f 100644
---- a/cmake/TrMacros.cmake
-+++ b/cmake/TrMacros.cmake
-@@ -391,7 +391,7 @@ function(tr_fixup_bundle_item BUNDLE_DIR BUNDLE_ITEMS DEP_DIRS)
- 
-             if(DEP_FULL_PATH MATCHES "[.]dylib$")
-                 get_filename_component(DEP_NAME "${DEP_FULL_PATH}" NAME)
--                file(COPY "${DEP_FULL_PATH}" DESTINATION "${BUNDLE_DIR}/Contents/MacOS/")
-+                file(COPY "${DEP_FULL_PATH}" DESTINATION "${BUNDLE_DIR}/Contents/MacOS/" FOLLOW_SYMLINK_CHAIN)
-                 set(DEP_BUNDLE_PATH "Contents/MacOS/${DEP_NAME}")
-             elseif(DEP_FULL_PATH MATCHES "^(.+)/(([^/]+[.]framework)/.+)$")
-                 set(DEP_NAME "${CMAKE_MATCH_2}")
--- 
-2.51.2
-
diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
index 470a088558..ba5af96ffe 100644
--- a/pkgs/applications/networking/p2p/transmission/4.nix
+++ b/pkgs/applications/networking/p2p/transmission/4.nix
@@ -24,7 +24,6 @@
   miniupnpc,
   dht,
   libnatpmp,
-  libiconv,
   # Build options
   enableGTK3 ? false,
   gtkmm3,
@@ -81,7 +80,7 @@
   };
 
   patches = [
-    ./0001-Fix-macro.patch
+    ./darwin-skip-bundle-fixup.patch
   ];
 
   outputs = [
@@ -212,17 +211,6 @@
       makeWrapper $out/Applications/Transmission.app/Contents/MacOS/Transmission $out/bin/transmission-mac
     '';
 
-  postFixup = optionalString enableMac ''
-    # The macOS bundle fixup collapses different store paths that share the
-    # basename libiconv.2.dylib into a single bundled file. libintl is linked
-    # against Darwin libiconv's ABI (_iconv), while libpsl pulls GNU libiconv
-    # (_libiconv) into the closure. Point libintl back at the Darwin store path
-    # to avoid the basename collision inside the app bundle.
-    install_name_tool \
-      -change @rpath/libiconv.2.dylib ${libiconv}/lib/libiconv.2.dylib \
-      $out/Applications/Transmission.app/Contents/MacOS/libintl.8.dylib
-  '';
-
   passthru.tests = {
     apparmor = nixosTests.transmission_4; # starts the service with apparmor enabled
     smoke-test = nixosTests.bittorrent;
diff --git a/pkgs/applications/networking/p2p/transmission/darwin-skip-bundle-fixup.patch b/pkgs/applications/networking/p2p/transmission/darwin-skip-bundle-fixup.patch
new file mode 100644
index 0000000000..7ac285b635
--- /dev/null
+++ b/pkgs/applications/networking/p2p/transmission/darwin-skip-bundle-fixup.patch
@@ -0,0 +1,49 @@
+diff --git a/cmake/TrMacros.cmake b/cmake/TrMacros.cmake
+index 2efa8767c8..cc17a47a5f 100644
+--- a/cmake/TrMacros.cmake
++++ b/cmake/TrMacros.cmake
+@@ -376,44 +376,6 @@
+ endfunction()
+ 
+ function(tr_fixup_bundle_item BUNDLE_DIR BUNDLE_ITEMS DEP_DIRS)
+-    while(BUNDLE_ITEMS)
+-        list(GET BUNDLE_ITEMS 0 ITEM)
+-        list(REMOVE_AT BUNDLE_ITEMS 0)
+-
+-        set(ITEM_FULL_BUNDLE_PATH "${BUNDLE_DIR}/${ITEM}")
+-        get_filename_component(ITEM_FULL_BUNDLE_DIR "${ITEM_FULL_BUNDLE_PATH}" PATH)
+-
+-        unset(ITEM_DEPS)
+-        get_prerequisites("${ITEM_FULL_BUNDLE_PATH}" ITEM_DEPS 1 0 "${ITEM_FULL_BUNDLE_PATH}" "${DEP_DIRS}")
+-
+-        foreach(DEP IN LISTS ITEM_DEPS)
+-            gp_resolve_item("${ITEM_FULL_BUNDLE_PATH}" "${DEP}" "${ITEM_FULL_BUNDLE_DIR}" "${DEP_DIRS}" DEP_FULL_PATH)
+-
+-            if(DEP_FULL_PATH MATCHES "[.]dylib$")
+-                get_filename_component(DEP_NAME "${DEP_FULL_PATH}" NAME)
+-                file(COPY "${DEP_FULL_PATH}" DESTINATION "${BUNDLE_DIR}/Contents/MacOS/")
+-                set(DEP_BUNDLE_PATH "Contents/MacOS/${DEP_NAME}")
+-            elseif(DEP_FULL_PATH MATCHES "^(.+)/(([^/]+[.]framework)/.+)$")
+-                set(DEP_NAME "${CMAKE_MATCH_2}")
+-                file(
+-                    COPY "${CMAKE_MATCH_1}/${CMAKE_MATCH_3}"
+-                    DESTINATION "${BUNDLE_DIR}/Contents/Frameworks/"
+-                    PATTERN "Headers" EXCLUDE)
+-                set(DEP_BUNDLE_PATH "Contents/Frameworks/${DEP_NAME}")
+-            else()
+-                message(FATAL_ERROR "Don't know how to fixup '${DEP_FULL_PATH}'")
+-            endif()
+-
+-            execute_process(COMMAND install_name_tool -change "${DEP}" "@rpath/${DEP_NAME}" "${ITEM_FULL_BUNDLE_PATH}")
+-
+-            set(DEP_FULL_BUNDLE_PATH "${BUNDLE_DIR}/${DEP_BUNDLE_PATH}")
+-            execute_process(COMMAND chmod u+w "${DEP_FULL_BUNDLE_PATH}")
+-            execute_process(COMMAND install_name_tool -id "@rpath/${DEP_NAME}" "${DEP_FULL_BUNDLE_PATH}")
+-
+-            list(REMOVE_ITEM BUNDLE_ITEMS "${DEP_BUNDLE_PATH}")
+-            list(APPEND BUNDLE_ITEMS "${DEP_BUNDLE_PATH}")
+-        endforeach()
+-    endwhile()
+ endfunction()
+ 
+ function(tr_glib_compile_resources TGT NAME INPUT_DIR INPUT_FILE OUTPUT_FILE_BASE)
```
I wasn’t able to test this, since the build fails even before this change for me (`error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/2OO6LJ0PHHCQ1/Darwin-2TNE4UKCUMBN2.pcm': 'No such file or directory'`), but there at least shouldn’t be any issues with the fixup trying to `chmod(1)` things if that code is deleted entirely.
