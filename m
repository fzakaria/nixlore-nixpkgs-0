From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: add pixi-editor package
Date: Mon, 04 Aug 2025 13:53:36 +0000
Message-ID: <430369.c3150815069@nixpkgs.nixlore.dev>
In-Reply-To: <430369@nixpkgs.nixlore.dev>
References: <430369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430369#issuecomment-3150815069
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it looks like the problem is where upstream has this sort of thing in PixiEditor.csproj:
```
  <ItemGroup Condition="'$(RuntimeIdentifier)'=='linux-x64'">
    <ProjectReference Include="..\PixiEditor.Linux\PixiEditor.Linux.csproj"/>
  </ItemGroup>
```
In `dotnet restore`, `RuntimeIdentifier`isn't set, but `RuntimeIdentifiers` is, since you can theoretically (we don't actually do that in nixpkgs) restore for multiple runtimes.  So really this should be a `Contains()`.

This is a little annoying to work around since we can't just set `RuntimeIdentifier` in `dotnetRestoreFlags`, because restore is called in a loop over the required runtime ids.

I think the best workaround is to add:
```
  postConfigure = "
    dotnetRestore src/PixiEditor.Linux/PixiEditor.Linux.csproj
  ";
```
You'll have to run `fetch-deps` again after that, but it fixes the build error for me.  There's no `meta` right now, so I'm not sure if you want to support darwin, but if you do, you'll probably want to add `PixiEditor.MacOs.csproj` as well.

Next one is:
```
       > /build/source/src/PixiEditor.Extensions.CommonApi/PixiEditor.Extensions.CommonApi.csproj(38,5): error MSB3073: The command "dotnet tool install --local protobuf-net.Protogen --version 3.2.52" exited with code 1.
```
This is happening because `protobuf-net.Progogen` isn't installed in restore.  We can work around this by adding to postConfigure:
```
    dotnet msbuild -t:InstallProtogen src/PixiEditor.Extensions.CommonApi/PixiEditor.Extensions.CommonApi.csproj
```
Next failure is:
```
  Unhandled exception: System.IO.DirectoryNotFoundException: Could not find a part of the path '/tmp/nix-shell.GncxHL/nuget.T5b1ga/packages/protobuf-net.protogen/3.2.52/tools'.
     at System.IO.Enumeration.FileSystemEnumerator`1.CreateDirectoryHandle(String path, Boolean ignoreNotFound)
     at System.IO.Enumeration.FileSystemEnumerator`1.Init()
     at System.IO.Enumeration.FileSystemEnumerable`1..ctor(String directory, FindTransform transform, EnumerationOptions options, Boolean isNormalized)
     at System.IO.Enumeration.FileSystemEnumerableFactory.UserDirectories(String directory, String expression, EnumerationOptions options)
     at System.IO.Directory.InternalEnumeratePaths(String path, String searchPattern, SearchTarget searchTarget, EnumerationOptions options)
     at System.IO.Directory.GetDirectories(String path, String searchPattern, EnumerationOptions enumerationOptions)
     at Microsoft.DotNet.ToolPackage.ToolPackageInstance..ctor(PackageId id, NuGetVersion version, DirectoryPath packageDirectory, DirectoryPath assetsJsonParentDirectory)
     at Microsoft.DotNet.Cli.ToolPackage.ToolPackageDownloader.<>c__DisplayClass8_0.<InstallPackage>b__0()
     at Microsoft.DotNet.Cli.TransactionalAction.Run[T](Func`1 action, Action commit, Action rollback)
     at Microsoft.DotNet.Tools.Tool.Install.ToolInstallLocalInstaller.Install(FilePath manifestFile, PackageId packageId)
     at Microsoft.DotNet.Tools.Tool.Install.ToolInstallLocalCommand.ExecuteInstallCommand(PackageId packageId)
     at Microsoft.DotNet.Tools.Tool.Install.ToolInstallLocalCommand.Execute()
     at System.CommandLine.Invocation.InvocationPipeline.Invoke(ParseResult parseResult)
     at Microsoft.DotNet.Cli.Program.ProcessArgs(String[] args, TimeSpan startupTime, ITelemetry telemetryClient)
/tmp/nix-shell.GncxHL/source/src/PixiEditor.Extensions.CommonApi/PixiEditor.Extensions.CommonApi.csproj(38,5): error MSB3073: The command "dotnet tool install --local protobuf-net.Protogen --version 3.2.52" exited with code 1.
```
I think this has to do with `dotnet tool` not understanding `NUGET_FALLBACK_PACKAGES`, so we can work around it by setting `linkNugetPackages = true`, which causes the dependencies to be linked into `NUGET_PACKAGES`.

That gets me a build, but it fails at runtime with:
```
Unhandled exception. System.InvalidOperationException: X11PlatformOptions.RenderingMode has a value of "Vulkan, Glx", but no options were applied.
   at Avalonia.X11.AvaloniaX11Platform.InitializeGraphics(X11PlatformOptions opts, X11Info info)
   at Avalonia.X11.AvaloniaX11Platform.Initialize(X11PlatformOptions options)
   at Avalonia.AvaloniaX11PlatformExtensions.<>c.<UseX11>b__0_0()
   at Avalonia.AppBuilder.SetupUnsafe()
   at Avalonia.AppBuilder.Setup()
   at Avalonia.AppBuilder.SetupWithLifetime(IApplicationLifetime lifetime)
   at Avalonia.ClassicDesktopStyleApplicationLifetimeExtensions.StartWithClassicDesktopLifetime(AppBuilder builder, String[] args, Action`1 lifetimeBuilder)
   at PixiEditor.Desktop.Program.Main(String[] args)
```
Maybe that's something to do with my system.
