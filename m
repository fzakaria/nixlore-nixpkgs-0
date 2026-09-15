From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wheelwizard: 2.5.1 -> 2.5.7
Date: Tue, 15 Sep 2026 13:58:53 +0000
Message-ID: <563509.c5681432875@nixpkgs.nixlore.dev>
In-Reply-To: <563509@nixpkgs.nixlore.dev>
References: <563509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563509#issuecomment-5681432875
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to fail on my nixos unstable :
```log
$ /nix/store/982dqxgv4jwj0sqg3yc60z17a5pi1n33-wheelwizard-2.5.7/bin/WheelWizard
[15:58:30 INF] Application start [Configuration: release, OS: linux]
[15:58:30 ERR] Failed to connect to Wayland display: System.DllNotFoundException: Unable to load shared library 'libwayland-client.so.0' or one of its dependencies. In order to help diagnose loading problems, consider using a tool like strace. If you're using glibc, consider setting the LD_DEBUG environment variable:
/nix/store/982dqxgv4jwj0sqg3yc60z17a5pi1n33-wheelwizard-2.5.7/lib/wheelwizard/libwayland-client.so.0: cannot open shared object file: No such file or directory
/nix/store/lhyh5hm1apjcwr6afhi2k8gsl85dq2d4-dotnet-runtime-10.0.11/share/dotnet/shared/Microsoft.NETCore.App/10.0.11/libwayland-client.so.0: cannot open shared object file: No such file or directory
/nix/store/982dqxgv4jwj0sqg3yc60z17a5pi1n33-wheelwizard-2.5.7/lib/wheelwizard/liblibwayland-client.so.0: cannot open shared object file: No such file or directory
/nix/store/lhyh5hm1apjcwr6afhi2k8gsl85dq2d4-dotnet-runtime-10.0.11/share/dotnet/shared/Microsoft.NETCore.App/10.0.11/liblibwayland-client.so.0: cannot open shared object file: No such file or directory
/nix/store/982dqxgv4jwj0sqg3yc60z17a5pi1n33-wheelwizard-2.5.7/lib/wheelwizard/libwayland-client.so.0.so: cannot open shared object file: No such file or directory
/nix/store/lhyh5hm1apjcwr6afhi2k8gsl85dq2d4-dotnet-runtime-10.0.11/share/dotnet/shared/Microsoft.NETCore.App/10.0.11/libwayland-client.so.0.so: cannot open shared object file: No such file or directory
/nix/store/982dqxgv4jwj0sqg3yc60z17a5pi1n33-wheelwizard-2.5.7/lib/wheelwizard/liblibwayland-client.so.0.so: cannot open shared object file: No such file or directory
/nix/store/lhyh5hm1apjcwr6afhi2k8gsl85dq2d4-dotnet-runtime-10.0.11/share/dotnet/shared/Microsoft.NETCore.App/10.0.11/liblibwayland-client.so.0.so: cannot open shared object file: No such file or directory

   at NWayland.Interop.LibWayland.wl_display_connect(String name)
   at NWayland.Protocols.Wayland.WlDisplay.Connect(String name, WlDisplayOptions options)
   at Avalonia.Wayland.Server.Interop.WaylandConnection..ctor(String path)
   at Avalonia.Wayland.Server.WaylandWorker.Probe(WaylandPlatformOptions options, ExceptionDispatchInfo& error)
[15:58:30 ERR] Application start failed
Avalonia.Wayland.AvaloniaWaylandException: Unable to connect to Wayland display
 ---> System.DllNotFoundException: Unable to load shared library 'libwayland-client.so.0' or one of its dependencies. In order to help diagnose loading problems, consider using a tool like strace. If you're using glibc, consider setting the LD_DEBUG environment variable:
/nix/store/982dqxgv4jwj0sqg3yc60z17a5pi1n33-wheelwizard-2.5.7/lib/wheelwizard/libwayland-client.so.0: cannot open shared object file: No such file or directory
/nix/store/lhyh5hm1apjcwr6afhi2k8gsl85dq2d4-dotnet-runtime-10.0.11/share/dotnet/shared/Microsoft.NETCore.App/10.0.11/libwayland-client.so.0: cannot open shared object file: No such file or directory
/nix/store/982dqxgv4jwj0sqg3yc60z17a5pi1n33-wheelwizard-2.5.7/lib/wheelwizard/liblibwayland-client.so.0: cannot open shared object file: No such file or directory
/nix/store/lhyh5hm1apjcwr6afhi2k8gsl85dq2d4-dotnet-runtime-10.0.11/share/dotnet/shared/Microsoft.NETCore.App/10.0.11/liblibwayland-client.so.0: cannot open shared object file: No such file or directory
/nix/store/982dqxgv4jwj0sqg3yc60z17a5pi1n33-wheelwizard-2.5.7/lib/wheelwizard/libwayland-client.so.0.so: cannot open shared object file: No such file or directory
/nix/store/lhyh5hm1apjcwr6afhi2k8gsl85dq2d4-dotnet-runtime-10.0.11/share/dotnet/shared/Microsoft.NETCore.App/10.0.11/libwayland-client.so.0.so: cannot open shared object file: No such file or directory
/nix/store/982dqxgv4jwj0sqg3yc60z17a5pi1n33-wheelwizard-2.5.7/lib/wheelwizard/liblibwayland-client.so.0.so: cannot open shared object file: No such file or directory
/nix/store/lhyh5hm1apjcwr6afhi2k8gsl85dq2d4-dotnet-runtime-10.0.11/share/dotnet/shared/Microsoft.NETCore.App/10.0.11/liblibwayland-client.so.0.so: cannot open shared object file: No such file or directory

   at NWayland.Interop.LibWayland.wl_display_connect(String name)
   at NWayland.Protocols.Wayland.WlDisplay.Connect(String name, WlDisplayOptions options)
   at Avalonia.Wayland.Server.Interop.WaylandConnection..ctor(String path)
   at Avalonia.Wayland.Server.WaylandWorker.Probe(WaylandPlatformOptions options, ExceptionDispatchInfo& error)
   --- End of inner exception stack trace ---
   at Avalonia.Wayland.WaylandPlatform.Initialize(WaylandPlatformOptions options)
   at Avalonia.AvaloniaWaylandPlatformExtensions.<>c.<UseWayland>b__0_0()
   at Avalonia.AppBuilder.SetupUnsafe()
   at Avalonia.AppBuilder.Setup()
   at Avalonia.AppBuilder.SetupWithLifetime(IApplicationLifetime lifetime)
   at Avalonia.ClassicDesktopStyleApplicationLifetimeExtensions.StartWithClassicDesktopLifetime(AppBuilder builder, String[] args, Action`1 lifetimeBuilder)
   at WheelWizard.Program.Main(String[] args) in /build/source/WheelWizard/Program.cs:line 29
```
