From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Fri, 06 Nov 2026 09:11:48 +0000
Message-ID: <583190.rc4490804151@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4485998269@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4485998269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4490804151
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum-examples/package.nix b/pkgs/by-name/ma/magnum-examples/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +
> +  # The following examples are currently failing:
> +
> +  # fails
> +  # unit tests for magnum's withVulkan fail
> +  withTexturedtriangleVulkanExample ? false,
> +  withTriangleVulkanExample ? false,
> +  # withTriangleSokolExample fails with:

I tried, magnum got built with
```
-DMAGNUM_BUILD_TESTS:BOOL=TRUE -DMAGNUM_BUILD_DEPRECATED:BOOL=FALSE -DMAGNUM_WITH_ANYIMAGEIMPORTER:BOOL=TRUE -DMAGNUM_WITH_ANYSCENEIMPORTER:BOOL=TRUE -DMAGNUM_WITH_AUDIO:BOOL=TRUE -DMAGNUM_WITH_GLFWAPPLICATION:BOOL=TRUE -DMAGNUM_WITH_GLXAPPLICATION:BOOL=FALSE -DMAGNUM_WITH_GLXCONTEXT:BOOL=FALSE -DMAGNUM_WITH_OBJIMPORTER:BOOL=TRUE -DMAGNUM_WITH_SDL2APPLICATION:BOOL=TRUE -DMAGNUM_WITH_VK:BOOL=FALSE -DMAGNUM_WITH_WINDOWLESSGLXAPPLICATION:BOOL=FALSE -DMAGNUM_WITH_GL:BOOL=FALSE -DMAGNUM_TARGET_GL:BOOL=FALSE
```
which results in
```
magnum-examples> /build/source/src/triangle-sokol/TriangleSokolExample.cpp: In constructor 'Magnum::Examples::TriangleSokolExample::TriangleSokolExample(const Magnum::Platform::Sdl2Application::Arguments&)':
magnum-examples> /build/source/src/triangle-sokol/TriangleSokolExample.cpp:65:40: error: 'Magnum::Platform::Sdl2Application::Configuration::WindowFlag' has not been declared
magnum-examples>    65 |         .setWindowFlags(Configuration::WindowFlag::Contextless|Configuration::WindowFlag::OpenGL)}
magnum-examples>       |                                        ^~~~~~~~~~
magnum-examples> /build/source/src/triangle-sokol/TriangleSokolExample.cpp:65:79: error: 'Magnum::Platform::Sdl2Application::Configuration::WindowFlag' has not been declared
magnum-examples>    65 |         .setWindowFlags(Configuration::WindowFlag::Contextless|Configuration::WindowFlag::OpenGL)}
magnum-examples>       |                                                                               ^~~~~~~~~~
magnum-examples> /build/source/src/triangle-sokol/TriangleSokolExample.cpp:65:98: error: no matching function for call to 'Magnum::Platform::Sdl2Application::Sdl2Application(<brace-enclosed initializer list>)'
magnum-examples>    65 |         .setWindowFlags(Configuration::WindowFlag::Contextless|Configuration::WindowFlag::OpenGL)}
magnum-examples>       |                                                                                                  ^
magnum-examples>   • there are 3 candidates
magnum-examples> In file included from /build/source/src/triangle-sokol/TriangleSokolExample.cpp:32:
magnum-examples>     • candidate 1: 'Magnum::Platform::Sdl2Application::Sdl2Application(const Arguments&, Corrade::NoCreateT)'
magnum-examples>       /nix/store/ybr9yzhpqdx6pidr42shpyqbh6pzx5b0-magnum-sokol-2020.06-unstable-2026-10-19/include/Magnum/Platform/Sdl2Application.h:716:18:
magnum-examples>         716 |         explicit Sdl2Application(const Arguments& arguments, NoCreateT);
magnum-examples>             |                  ^~~~~~~~~~~~~~~
magnum-examples>       • conversion of argument 2 would be ill-formed:
magnum-examples>     • candidate 2: 'Magnum::Platform::Sdl2Application::Sdl2Application(const Arguments&)'
magnum-examples>       /nix/store/ybr9yzhpqdx6pidr42shpyqbh6pzx5b0-magnum-sokol-2020.06-unstable-2026-10-19/include/Magnum/Platform/Sdl2Application.h:706:18:
magnum-examples>         706 |         explicit Sdl2Application(const Arguments& arguments);
magnum-examples>             |                  ^~~~~~~~~~~~~~~
magnum-examples>       • candidate expects 1 argument, 2 provided
magnum-examples>     • candidate 3: 'Magnum::Platform::Sdl2Application::Sdl2Application(const Arguments&, const Configuration&)'
magnum-examples>       /nix/store/ybr9yzhpqdx6pidr42shpyqbh6pzx5b0-magnum-sokol-2020.06-unstable-2026-10-19/include/Magnum/Platform/Sdl2Application.h:705:18:
magnum-examples>         705 |         explicit Sdl2Application(const Arguments& arguments, const Configuration& configuration);
magnum-examples>             |                  ^~~~~~~~~~~~~~~
magnum-examples>       • conversion of argument 2 would be ill-formed:
magnum-examples> /build/source/src/triangle-sokol/TriangleSokolExample.cpp: In member function 'virtual void Magnum::Examples::TriangleSokolExample::drawEvent()':
magnum-examples> /build/source/src/triangle-sokol/TriangleSokolExample.cpp:154:40: error: 'framebufferSize' was not declared in this scope
magnum-examples>   154 |         sg_begin_default_pass(&action, framebufferSize().x(), framebufferSize().y());
magnum-examples>       |                                        ^~~~~~~~~~~~~~~
magnum-examples> /build/source/src/triangle-sokol/TriangleSokolExample.cpp:169:5: error: 'swapBuffers' was not declared in this scope
magnum-examples>   169 |     swapBuffers();
magnum-examples>       |     ^~~~~~~~~~~
magnum-examples> make[2]: *** [src/triangle-sokol/CMakeFiles/magnum-triangle-sokol.dir/build.make:79: src/triangle-sokol/CMakeFiles/magnum-triangle-sokol.dir/TriangleSokolExample.cpp.o] Error 1
magnum-examples> make[1]: *** [CMakeFiles/Makefile2:160: src/triangle-sokol/CMakeFiles/magnum-triangle-sokol.dir/all] Error 2
magnum-examples> make: *** [Makefile:136: all] Error 2
```
So some API mismatch. I haven't investigated further yet.
