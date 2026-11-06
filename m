From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Fri, 06 Nov 2026 14:27:04 +0000
Message-ID: <583190.rc4493459934@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4486231608@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4486231608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4493459934
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum/package.nix b/pkgs/by-name/ma/magnum/package.nix
> @@ -0,0 +1,179 @@
> [...]
> +  withSDL2Application ? true,
> +  withStbImageImporter ? false,
> +  withWindowlessGlxApplication ? true,
> +  # keep-sorted end
> +
> +  # failing
> +  #  Starting Magnum::Vk::Test::ShaderTest with 12 test cases...
> +  # magnum> Utility::Path::read(): can't open ShaderTestFiles/vert-frag.spv: error 2 (No such file or directory)

Oh no, so actually unless `MAGNUM_BUILD_VK_TESTS=ON`, some tests such as `VkShaderTest` are run, but `VK_TEST_DIR` is not set.

The following patch fixes the `VkShaderTest` `FILES` issue.
```
diff --git a/src/Magnum/Vk/Test/CMakeLists.txt b/src/Magnum/Vk/Test/CMakeLists.txt
index a9606770d..af407cef9 100644
--- a/src/Magnum/Vk/Test/CMakeLists.txt
+++ b/src/Magnum/Vk/Test/CMakeLists.txt
@@ -29,17 +29,17 @@
 # property that would have to be set on each target separately.
 set(CMAKE_FOLDER "Magnum/Vk/Test")
 
+if(CORRADE_TARGET_ANDROID)
+    set(VK_TEST_DIR ".")
+else()
+    set(VK_TEST_DIR ${CMAKE_CURRENT_SOURCE_DIR})
+endif()
+
 # Inputs to configure.h needed only by Vulkan tests
 if(MAGNUM_BUILD_VK_TESTS)
     # Otherwise CMake complains that Corrade::PluginManager is not found, wtf
     find_package(Corrade REQUIRED PluginManager)
 
-    if(CORRADE_TARGET_ANDROID)
-        set(VK_TEST_DIR ".")
-    else()
-        set(VK_TEST_DIR ${CMAKE_CURRENT_SOURCE_DIR})
-    endif()
-
     if(NOT MAGNUM_BUILD_PLUGINS_STATIC)
         if(MAGNUM_WITH_ANYIMAGEIMPORTER)
             set(ANYIMAGEIMPORTER_PLUGIN_FILENAME $<TARGET_FILE:AnyImageImporter>)
```
Now `VkSamplerTest` fails with
```
magnum> 256/291 Test #263: VkSamplerTest ..........................***Failed    0.01 sec
magnum> Starting Magnum::Vk::Test::SamplerTest with 23 test cases...
magnum>     OK [01] debugFilter()
magnum>     OK [02] debugMipmap()
magnum>     OK [03] debugWrapping()
magnum>     OK [04] mapFilter()
magnum>     OK [05] mapFilterInvalid()
magnum>     OK [06] mapMipmap()
magnum>     OK [07] mapMipmapInvalid()
magnum>     OK [08] mapWrapping()
magnum>     OK [09] mapWrappingVector()
magnum>     OK [10] mapWrappingInvalid()
magnum>     OK [11] createInfoConstruct()
magnum>  XPASS [12] createInfoConstructNoInit() at /build/source/src/Magnum/Vk/Test/SamplerTest.cpp:200
magnum>         info->sType and VK_STRUCTURE_TYPE_SAMPLER_CREATE_INFO were expected to fail the comparison.
magnum>     OK [13] createInfoConstructFromVk()
magnum>     OK [14] createInfoSetFilter<SamplerFilter>()
magnum>     OK [15] createInfoSetFilter<Magnum::SamplerFilter>()
magnum>     OK [16] createInfoSetMipmap<SamplerMipmap>()
magnum>     OK [17] createInfoSetMipmap<Magnum::SamplerMipmap>()
magnum>     OK [18] createInfoSetWrapping<SamplerWrapping>()
magnum>     OK [19] createInfoSetWrapping<Magnum::SamplerWrapping>()
magnum>     OK [20] createInfoSetWrappingSingleValue<SamplerWrapping>()
magnum>     OK [21] createInfoSetWrappingSingleValue<Magnum::SamplerWrapping>()
magnum>     OK [22] constructNoCreate()
magnum>     OK [23] constructCopy()
magnum> Finished Magnum::Vk::Test::SamplerTest with 1 errors out of 53 checks.
```
