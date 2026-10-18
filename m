From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-mono: allow using dotnet from environment
Date: Sun, 18 Oct 2026 11:40:00 +0000
Message-ID: <563053.c6249473710@nixpkgs.nixlore.dev>
In-Reply-To: <563053@nixpkgs.nixlore.dev>
References: <563053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563053#issuecomment-6249473710
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pushed out a commit that does what I think you intended - with that flag set to `true` I'm getting the following logs:

logs:
```
$ nix-build -E 'with import ./. {}; godotPackages_4_7.godot-mono.override { useDotnetFromEnv = true; }' -o result-godot-mono
these 2 derivations will be built:
  /nix/store/v28968fvqb7cvdhgs6cxgrpfnhzmy0ws-godot-mono-4.7.2-stable.drv
  /nix/store/3nvc9vprf4jpbrzqgq0yx11jxj84llqi-godot-mono-wrapper-4.7.2-stable.drv
building '/nix/store/v28968fvqb7cvdhgs6cxgrpfnhzmy0ws-godot-mono-4.7.2-stable.drv'...
structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/q3lxhsakghadlw24mrmry4cafsyr8qz3-source
source root is source
separate-debug-info: recording checksum of source files for debug support...
Running phase: patchPhase
Running phase: configureNuget
The template "NuGet Config" was created successfully.

Processing post-creation actions...


Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Project `GodotTools.OpenVisualStudio/GodotTools.OpenVisualStudio.csproj` removed from the solution.
  Determining projects to restore...
  Restored /build/source/modules/mono/glue/GodotSharp/GodotPlugins/GodotPlugins.csproj (in 49 ms).
  Restored /build/source/modules/mono/glue/GodotSharp/GodotSharpEditor/GodotSharpEditor.csproj (in 49 ms).
  Restored /build/source/modules/mono/glue/GodotSharp/GodotSharp/GodotSharp.csproj (in 51 ms).
  Restored /build/source/modules/mono/glue/GodotSharp/Godot.SourceGenerators.Internal/Godot.SourceGenerators.Internal.csproj (in 90 ms).
  Determining projects to restore...
  Restored /build/source/modules/mono/editor/GodotTools/GodotTools.Core/GodotTools.Core.csproj (in 43 ms).
  Restored /build/source/modules/mono/editor/GodotTools/GodotTools.Shared/GodotTools.Shared.csproj (in 43 ms).
  Restored /build/source/modules/mono/editor/GodotTools/GodotTools.IdeMessaging/GodotTools.IdeMessaging.csproj (in 79 ms).
  Restored /build/source/modules/mono/editor/GodotTools/GodotTools.BuildLogger/GodotTools.BuildLogger.csproj (in 108 ms).
  Restored /build/source/modules/mono/editor/Godot.NET.Sdk/Godot.SourceGenerators/Godot.SourceGenerators.csproj (in 190 ms).
  Restored /build/source/modules/mono/editor/GodotTools/GodotTools.ProjectEditor/GodotTools.ProjectEditor.csproj (in 203 ms).
  Restored /build/source/modules/mono/editor/GodotTools/GodotTools/GodotTools.csproj (in 229 ms).
  1 of 8 projects are up-to-date for restore.
  Determining projects to restore...
  Restored /build/source/modules/mono/editor/Godot.NET.Sdk/Godot.NET.Sdk/Godot.NET.Sdk.csproj (in 42 ms).
  Restored /build/source/modules/mono/editor/Godot.NET.Sdk/Godot.SourceGenerators.Sample/Godot.SourceGenerators.Sample.csproj (in 48 ms).
  Restored /build/source/modules/mono/editor/Godot.NET.Sdk/Godot.SourceGenerators.Tests/Godot.SourceGenerators.Tests.csproj (in 223 ms).
  3 of 6 projects are up-to-date for restore.
no configure script, doing nothing
Running phase: buildPhase
scons build flags: -j5 alsa=true builtin_clipper2=true builtin_msdfgen=true builtin_rvo2_2d=true builtin_rvo2_3d=true builtin_xatlas=true ccflags=-fno-strict-aliasing dbus=true debug_symbols=true fontconfig=true linkflags=-Wl\,--build-id module_mono_enabled=true platform=linuxbsd precision=single production=true pulseaudio=true redirect_build_objects=false speechd=true target=editor touch=true udev=true use_sowrap=false wayland=true x11=true prefix=/nix/store/s1kdv73hhvggrysgsc6wmk749ism9nda-godot-mono-4.7.2-stable
scons: Reading SConscript files ...
Package harfbuzz-vector was not found in the pkg-config search path.
Perhaps you should add the directory containing `harfbuzz-vector.pc'
to the PKG_CONFIG_PATH environment variable
No package 'harfbuzz-vector' found
OSError: 'pkg-config harfbuzz harfbuzz-icu harfbuzz-raster harfbuzz-vector --cflags --libs' exited 1:
  File "/build/source/SConstruct", line 702:
    detect.configure(env)
  File "/build/source/platform/linuxbsd/detect.py", line 259:
    env.ParseConfig("pkg-config harfbuzz harfbuzz-icu harfbuzz-raster harfbuzz-vector --cflags --libs")
  File "/nix/store/99fbjgi7l6z4jf7yxg591ff5vzhnsbyr-scons-4.10.1/lib/python3.14/site-packages/SCons/Environment.py", line 1867:
    return function(self, self.backtick(command), unique)
  File "/nix/store/99fbjgi7l6z4jf7yxg591ff5vzhnsbyr-scons-4.10.1/lib/python3.14/site-packages/SCons/Environment.py", line 816:
    raise OSError(f'{command!r} exited {cp.returncode}')
```
