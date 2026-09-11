From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender-oneapi: init
Date: Fri, 11 Sep 2026 12:19:55 +0000
Message-ID: <541907.c5634342540@nixpkgs.nixlore.dev>
In-Reply-To: <541907@nixpkgs.nixlore.dev>
References: <541907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541907#issuecomment-5634342540
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like I've hit a wall.
Without `useOldCXXAbi`, it fails during linking:
```
[100%] Linking CXX executable ../../bin/blender
/nix/store/5pa1282x1sasbwhmnah6bny1g9pc2lj1-binutils-2.46/bin/ld.bfd: ../../lib/libbf_render_hydra.a(engine.cc.o): in function `blender::render::hydra::Engine::Engine(blender::RenderEngine*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)':
engine.cc:(.text+0x3d4): undefined reference to `pxrInternal_v0_26_5__pxrReserved__::HdRendererPluginRegistry::CreateRenderDelegate(pxrInternal_v0_26_5__pxrReserved__::TfToken const&, pxrInternal_v0_26_5__pxrReserved__::TfHashMap<pxrInternal_v0_26_5__pxrReserved__::TfToken, pxrInternal_v0_26_5__pxrReserved__::VtValue, pxrInternal_v0_26_5__pxrReserved__::TfToken::HashFunctor, std::equal_to<pxrInternal_v0_26_5__pxrReserved__::TfToken>, std::allocator<std::pair<pxrInternal_v0_26_5__pxrReserved__::TfToken const, pxrInternal_v0_26_5__pxrReserved__::VtValue> > > const&)'
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [source/creator/CMakeFiles/blender.dir/build.make:581: bin/blender] Error 1
make[1]: *** [CMakeFiles/Makefile2:11756: source/creator/CMakeFiles/blender.dir/all] Error 2
make: *** [Makefile:166: all] Error 2
```
This seems to imply that I need to disable the new CXX ABI as per https://github.com/Autodesk/maya-usd/issues/752#issuecomment-691791629 and https://github.com/PixarAnimationStudios/OpenUSD/issues/3472#issuecomment-2558594321.

However, if I add `useOldCXXAbi` to `nativeBuildInputs`, the build fails much earlier:
```
Compilation from IR - skipping loading of FCL
Build succeeded for : bmg.
Compilation from IR - skipping loading of FCL
Build succeeded for : lnl.
Compilation from IR - skipping loading of FCL
Build succeeded for : ptl.

[ 36%] Built target cycles_kernel_oneapi
make: *** [Makefile:166: all] Error 2
```
Not sure what to try next...
