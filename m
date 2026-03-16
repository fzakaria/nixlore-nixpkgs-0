From: "solonovamax" <solonovamax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] depthai-core: init at 3.5.0
Date: Mon, 16 Mar 2026 04:45:21 +0000
Message-ID: <500215.rc2938119873@nixpkgs.nixlore.dev>
In-Reply-To: <500215.patch.19a4f3ba3576@nixpkgs.nixlore.dev>
References: <500215@nixpkgs.nixlore.dev> <500215.patch.19a4f3ba3576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500215#discussion_r2938119873
X-GitHub-Login: solonovamax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-data/package.nix b/pkgs/by-name/de/depthai-data/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    homepage = "https://github.com/Amronos/depthai-data";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [
> +      amronos
> +    ];
> +  };
> +})

would it not be best to just download the data from their artifactory directly? as an example, in https://github.com/lopsided98/nix-ros-overlay/issues/412#issuecomment-3992965626 I have something similar to the following:
```nix
let
    depthai-device-fwp = fetchurl {
        url = "https://artifacts.luxonis.com/artifactory/luxonis-myriad-snapshot-local/depthai-device-side/a62b2ccb0bc493c2fb41694cb81c08887be24c52/depthai-device-fwp-a62b2ccb0bc493c2fb41694cb81c08887be24c52.tar.xz";
        hash = "sha256-njwp9WIq0OyEIsHx4hoHhbRAr+W3tl/PnmQ77OBgbZc=";
    };
    
    depthai-bootloader-fwp = fetchurl {
        url = "https://artifacts.luxonis.com/artifactory/luxonis-myriad-release-local/depthai-bootloader/0.0.28/depthai-bootloader-fwp-0.0.28.tar.xz";
        hash = "sha256-5xQ7vj0BLt2dgZQKC+Ug6BVkcIt7TsebBx1wF1i7gow=";
    };
in
stdenv.mkDerivation {
    /* ... */
    cmakeFlags = [
        /* ... */
        (lib.cmakeFeature "DEPTHAI_DEVICE_FWP" "${depthai-device-fwp}")
        (lib.cmakeFeature "DEPTHAI_BOOTLOADER_FWP" "${depthai-bootloader-fwp}")
        /* ... */
    ];
    /* ... */
}
```
and then this patch:
```diff
From: solonovamax <solonovamax@12oclockpoint.com>
Date: Tue, 10 Feb 2026 14:11:19 -0500
Subject: [PATCH] Remove automatic download of firmware

diff --git a/cmake/DepthaiBootloaderDownloader.cmake b/cmake/DepthaiBootloaderDownloader.cmake
index 5d1540159..bec4bba1d 100644
--- a/cmake/DepthaiBootloaderDownloader.cmake
+++ b/cmake/DepthaiBootloaderDownloader.cmake
@@ -187,17 +187,8 @@ function(DepthaiBootloaderDownload)

     # Download depthai-bootloader firmware package
     message(STATUS "Downloading and checking depthai-bootloader-fwp.tar.xz")
-    DownloadAndChecksum(
-        "${_download_directory_url}/depthai-bootloader-fwp-${_version_commit_identifier}.tar.xz" # File
-        "${_download_directory_url}/depthai-bootloader-fwp-${_version_commit_identifier}.tar.xz.sha256" # File checksum
-        "${folder}/depthai-bootloader-fwp-${_version_commit_identifier}.tar.xz"
-        status
-    )
-    if(${status})
-        message(STATUS "\nCouldn't download depthai-bootloader-fwp.tar.xz\n")
-        PrintErrorMessage(${status})
-        message(FATAL_ERROR "Aborting.\n")
-    endif()
+    file(MAKE_DIRECTORY "${folder}")
+    file(COPY_FILE "${DEPTHAI_BOOTLOADER_FWP}" "${folder}/depthai-bootloader-fwp-${_version_commit_identifier}.tar.xz")
     # add depthai-bootloader-fwp.tar.xz to list
     list(APPEND "${output_list_var}" "${folder}/depthai-bootloader-fwp-${_version_commit_identifier}.tar.xz")

diff --git a/cmake/DepthaiDownloader.cmake b/cmake/DepthaiDownloader.cmake
index 92c73f527..f2972e886 100644
--- a/cmake/DepthaiDownloader.cmake
+++ b/cmake/DepthaiDownloader.cmake
@@ -210,18 +210,8 @@ function(DepthaiDownload)


     # Download depthai-device firmware package
-    message(STATUS "Downloading and checking depthai-device-fwp.tar.xz")
-    DownloadAndChecksum(
-        "${_download_directory_url}/depthai-device-fwp-${_version_commit_identifier}.tar.xz" # File
-        "${_download_directory_url}/depthai-device-fwp-${_version_commit_identifier}.tar.xz.sha256" # File checksum
-        "${folder}/depthai-device-fwp-${_version_commit_identifier}.tar.xz"
-        status
-    )
-    if(${status})
-        message(STATUS "\nCouldn't download depthai-device-fwp.tar.xz\n")
-        PrintErrorMessage(${status})
-        message(FATAL_ERROR "Aborting.\n")
-    endif()
+    file(MAKE_DIRECTORY "${folder}")
+    file(COPY_FILE "${DEPTHAI_DEVICE_FWP}" "${folder}/depthai-device-fwp-${_version_commit_identifier}.tar.xz")
     # add depthai-device-fwp.tar.xz to list
     list(APPEND "${output_list_var}" "${folder}/depthai-device-fwp-${_version_commit_identifier}.tar.xz")
```
mind you, this is for 2.x not 3.x, but the idea would be the same.
