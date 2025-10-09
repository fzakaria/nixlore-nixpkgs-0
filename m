From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ois: fix cmake 4 compatibility
Date: Thu, 09 Oct 2025 19:40:39 +0000
Message-ID: <449741.c3387259054@nixpkgs.nixlore.dev>
In-Reply-To: <449741@nixpkgs.nixlore.dev>
References: <449741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449741#issuecomment-3387259054
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like at least for Linux targets removing this line from the `CMakeLists.txt` fixes the build failure? I guess this is not allowed anymore. Not sure if anything else should be done but it looks like there's a related issue upstream to update the `CMakeLists.txt` [here](https://github.com/wgois/OIS/pull/98).

If we're going to patch the `CMakeLists.txt` though I guess we should probably just patch the minimum version in the file directly so this patch should work.
```diff
diff --git a/CMakeLists.txt b/CMakeLists.txt
index 951b2b1..006b36b 100644
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -1,4 +1,4 @@
-cmake_minimum_required(VERSION 2.8)
+cmake_minimum_required(VERSION 3.10)
 project(OIS)
 
 set(CMAKE_MODULE_PATH ${CMAKE_CURRENT_SOURCE_DIR}/CmakeModules)
@@ -218,7 +218,6 @@ endif()
 if(UNIX)
 
     if (NOT APPLE)
-        add_dependencies(OIS X11)
         target_link_libraries(OIS X11)
     endif()
 

```
