From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages_{8..11}: add support for cross compilation
Date: Thu, 01 Oct 2026 15:56:48 +0000
Message-ID: <564606.c5935222582@nixpkgs.nixlore.dev>
In-Reply-To: <564606@nixpkgs.nixlore.dev>
References: <564606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564606#issuecomment-5935222582
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty happy with this now.  After removing `multi-cc`, the changes to non-cross packages are minimal.

10 builds from x86_64-linux to aarch64-linux and riscv64-linux. 

8 on both platforms fails with:

```
    /build/dotnet-8.0.131/.dotnet/sdk/8.0.131/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.FrameworkReferenceResolution.targets(90,5): error NETSDK1094: Unable to optimize assemblies for performance: a valid runtime package was not found. Either set the PublishReadyToRun property to false, or use a supported runtime identifier when publishing. When targeting .NET 6 or higher, make sure to restore packages with the PublishReadyToRun property set to true. [/build/dotnet-8.0.131/src/runtime/artifacts/source-build/self/src/Build.proj]
```

9 aarch64 fails with:

```
    /build/dotnet-9.0.121/src/runtime/src/coreclr/tools/aot/ILCompiler/ILCompiler.csproj : error NU1100: Unable to resolve 'Microsoft.NETCore.App.Runtime.linux-arm64 (= 9.0.20)' for 'net9.0'. PackageSourceMapping is enabled, the following source(s) were not considered: /build/dotnet-9.0.121/.dotnet/library-packs, prebuilt, previously-source-built, reference-packages, source-built-command-line-api, source-built-emsdk, source-built-source-build-externals, source-built-transport-arcade, source-built-transport-cecil, source-built-transport-emsdk. [/build/dotnet-9.0.121/src/runtime/Build.proj]
```

9 riscv64 fails with:

```
    /build/dotnet-9.0.121/src/aspnetcore/eng/targets/ResolveReferences.targets(183,5): error MSB3245: Could not resolve this reference. Could not locate the package or project for "Microsoft.NETCore.App.Runtime.linux-riscv64". Did you update baselines and dependencies lists? See docs/ReferenceResolution.md for more details. [/build/dotnet-9.0.121/src/aspnetcore/src/Framework/App.Runtime/src/Microsoft.AspNetCore.App.Runtime.csproj]
```

11 riscv64 fails with:

```
"$ .dotnet/packs/runtime.linux-x64.Microsoft.DotNet.ILCompiler/11.0.0-rc.1.26425.128/tools/ilc" @"src/aspnetcore/artifacts/obj/dotnet-user-secrets/Release/net11.0/linux-riscv64/native/dotnet-user-secrets.ilc.rsp"
Error: Unable to load shared library 'clrjit_unix_riscv64_x64' or one of its dependencies. In order to help diagnose loading problems, consider using a tool like strace. If you're using glibc, consider setting the LD_DEBUG environment variable:
```

I think this is some sort of upstream problem because it's looking for it in:

```
.dotnet/packs/runtime.linux-x64.Microsoft.DotNet.ILCompiler/11.0.0-rc.1.26425.128/tools/clrjit_unix_riscv64_x64.so
```

But that's the bootstrap SDK which isn't expected to have it.  It does exist here:

```
./src/aspnetcore/artifacts/.packages/microsoft.netcore.app.crossgen2.linux-x64/11.0.0-rc.1.26425.128/tools/libclrjit_unix_riscv64_x64.so
```
