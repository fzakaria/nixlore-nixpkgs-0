From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: riscv bootstrap
Date: Fri, 02 Oct 2026 23:36:45 +0000
Message-ID: <569501.c5963150827@nixpkgs.nixlore.dev>
In-Reply-To: <569501@nixpkgs.nixlore.dev>
References: <569501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569501#issuecomment-5963150827
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I confirm `dotnet-vmr-10.0.12-riscv64-linux` build ok :

```
nom-build https://github.com/NixOS/nixpkgs/archive/refs/pull/569501/head.tar.gz \
                                -A dotnetCorePackages.dotnet_10.vmr \
                                --system riscv64-linux \
                                --option extra-platforms "x86_64-linux"
```

Same issue as @JamieMagee i think is more related to qemu.

```
┃        > Running phase: configurePhase
┃        > System.IO.IOException: Not enough storage is available to process this command. : 'NuGet-Migrations'. One or more system calls failed: pthread_mutex_init(...) == ENOTSUP/EOPNOTSU…
┃        >    at System.Threading.Mutex.CreateMutexCore(Boolean initiallyOwned, String name, NamedWaitHandleOptionsInternal options, Boolean& createdNew)
┃        >    at System.Threading.Mutex..ctor(Boolean initiallyOwned, String name)
┃        >    at NuGet.Common.Migrations.MigrationRunner.Run(String migrationsDirectory, IEnvironmentVariableReader environmentVariableReader)
┃        >    at Microsoft.DotNet.Configurer.DotnetFirstTimeUseConfigurer.Configure()
┃        >    at Microsoft.DotNet.Cli.Program.ConfigureDotNetForFirstTimeUse(IFirstTimeUseNoticeSentinel firstTimeUseNoticeSentinel, IAspNetCertificateSentinel aspNetCertificateSentinel, IF…
┃        >    at Microsoft.DotNet.Cli.Program.ProcessArgs(String[] args, TimeSpan startupTime)
┃        >    at Microsoft.DotNet.Cli.Program.Main(String[] args)

```

Best Regards
