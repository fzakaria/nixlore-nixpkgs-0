From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/technitium-dns-server: crash on service start
Date: Fri, 31 Jul 2026 11:28:12 +0000
Message-ID: <470463.c5142362981@nixpkgs.nixlore.dev>
In-Reply-To: <470463@nixpkgs.nixlore.dev>
References: <470463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470463#issuecomment-5142362981
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I reproduced it on another machine. I have removed `/var/lib/private/technitium-dns-server/` and it still failed to boot. Currently `nixos-version` reports `26.05.20260719.fd14620 (Yarara)`.
```
Jul 31 19:27:45 nas01 systemd[1]: technitium-dns-server.service: Scheduled restart job, restart counter is at 91.
Jul 31 19:27:45 nas01 systemd[1]: Started Technitium DNS Server.
Jul 31 19:27:46 nas01 technitium-dns-server[12206]: Stack overflow.
Jul 31 19:27:46 nas01 technitium-dns-server[12206]: Repeated 174360 times:
Jul 31 19:27:46 nas01 technitium-dns-server[12206]: --------------------------------
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at System.IO.FileSystemWatcher+RunningInstance+WatchedDirectory.Write(System.Text.StringBuilder, Boolean)
Jul 31 19:27:46 nas01 technitium-dns-server[12206]: --------------------------------
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at System.IO.FileSystemWatcher+RunningInstance+WatchedDirectory.GetPath(Boolean, System.String)
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at System.IO.FileSystemWatcher+RunningInstance.AddDirectoryWatchUnlocked(WatchedDirectory, System.String)
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at System.IO.FileSystemWatcher+RunningInstance.AddDirectoryWatchUnlocked(WatchedDirectory, System.String)
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at System.IO.FileSystemWatcher+RunningInstance.AddDirectoryWatchUnlocked(WatchedDirectory, System.String)
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at System.IO.FileSystemWatcher+RunningInstance.AddDirectoryWatchUnlocked(WatchedDirectory, System.String)
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at System.IO.FileSystemWatcher.StartRaisingEvents()
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at Microsoft.Extensions.FileProviders.Physical.PhysicalFilesWatcher.TryEnableFileSystemWatcher()
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at Microsoft.Extensions.FileProviders.Physical.PhysicalFilesWatcher.CreateFileChangeToken(System.String)
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at Microsoft.Extensions.Primitives.ChangeToken+ChangeTokenRegistration`1[[System.__Canon, System.Private.CoreLib, Version=10.0.0.0, Culture=neutral, PublicKeyToken=7cec85d7bea7798e]]..ctor(System.Func`1<Microsoft.Extensions.Primitives.IChangeToken>, System.Action`1<System.__Canon>, System.__Canon)
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at Microsoft.Extensions.Primitives.ChangeToken.OnChange(System.Func`1<Microsoft.Extensions.Primitives.IChangeToken>, System.Action)
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at Microsoft.Extensions.Configuration.FileConfigurationProvider..ctor(Microsoft.Extensions.Configuration.FileConfigurationSource)
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at Microsoft.Extensions.Configuration.Json.JsonConfigurationSource.Build(Microsoft.Extensions.Configuration.IConfigurationBuilder)
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at Microsoft.Extensions.Configuration.ConfigurationManager.AddSource(Microsoft.Extensions.Configuration.IConfigurationSource)
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at Microsoft.Extensions.Configuration.ConfigurationManager.Microsoft.Extensions.Configuration.IConfigurationBuilder.Add(Microsoft.Extensions.Configuration.IConfigurationSource)
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at Microsoft.Extensions.Hosting.HostingHostBuilderExtensions.ApplyDefaultAppConfiguration(Microsoft.Extensions.Hosting.HostBuilderContext, Microsoft.Extensions.Configuration.IConfigurationBuilder, System.String[])
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at Microsoft.Extensions.Hosting.HostApplicationBuilder..ctor(Microsoft.Extensions.Hosting.HostApplicationBuilderSettings)
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at Microsoft.AspNetCore.Builder.WebApplicationBuilder..ctor(Microsoft.AspNetCore.Builder.WebApplicationOptions, System.Action`1<Microsoft.Extensions.Hosting.IHostBuilder>)
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at Microsoft.AspNetCore.Builder.WebApplication.CreateBuilder()
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at DnsServerCore.DnsWebService+<StartWebServiceAsync>d__72.MoveNext()
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at System.Runtime.CompilerServices.AsyncMethodBuilderCore.Start[[DnsServerCore.DnsWebService+<StartWebServiceAsync>d__72, DnsServerCore, Version=15.3.0.0, Culture=neutral, PublicKeyToken=null]](<StartWebServiceAsync>d__72 ByRef)
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at System.Runtime.CompilerServices.AsyncTaskMethodBuilder.Start[[DnsServerCore.DnsWebService+<StartWebServiceAsync>d__72, DnsServerCore, Version=15.3.0.0, Culture=neutral, PublicKeyToken=null]](<StartWebServiceAsync>d__72 ByRef)
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at DnsServerCore.DnsWebService.StartWebServiceAsync(Boolean)
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at DnsServerCore.DnsWebService+<TryStartWebServiceAsync>d__71.MoveNext()
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at System.Runtime.CompilerServices.AsyncMethodBuilderCore.Start[[DnsServerCore.DnsWebService+<TryStartWebServiceAsync>d__71, DnsServerCore, Version=15.3.0.0, Culture=neutral, PublicKeyToken=null]](<TryStartWebServiceAsync>d__71 ByRef)
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at System.Runtime.CompilerServices.AsyncTaskMethodBuilder.Start[[DnsServerCore.DnsWebService+<TryStartWebServiceAsync>d__71, DnsServerCore, Version=15.3.0.0, Culture=neutral, PublicKeyToken=null]](<TryStartWebServiceAsync>d__71 ByRef)
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at DnsServerCore.DnsWebService.TryStartWebServiceAsync(System.Collections.Generic.IReadOnlyList`1<System.Net.IPAddress>, Int32, Int32)
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at DnsServerCore.DnsWebService+<StartAsync>d__92.MoveNext()
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at System.Runtime.CompilerServices.AsyncMethodBuilderCore.Start[[DnsServerCore.DnsWebService+<StartAsync>d__92, DnsServerCore, Version=15.3.0.0, Culture=neutral, PublicKeyToken=null]](<StartAsync>d__92 ByRef)
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at System.Runtime.CompilerServices.AsyncTaskMethodBuilder.Start[[DnsServerCore.DnsWebService+<StartAsync>d__92, DnsServerCore, Version=15.3.0.0, Culture=neutral, PublicKeyToken=null]](<StartAsync>d__92 ByRef)
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at DnsServerCore.DnsWebService.StartAsync(Boolean)
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at DnsServerApp.Program+<Main>d__0.MoveNext()
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at System.Runtime.CompilerServices.AsyncMethodBuilderCore.Start[[DnsServerApp.Program+<Main>d__0, DnsServerApp, Version=15.3.0.0, Culture=neutral, PublicKeyToken=null]](<Main>d__0 ByRef)
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at System.Runtime.CompilerServices.AsyncTaskMethodBuilder.Start[[DnsServerApp.Program+<Main>d__0, DnsServerApp, Version=15.3.0.0, Culture=neutral, PublicKeyToken=null]](<Main>d__0 ByRef)
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at DnsServerApp.Program.Main(System.String[])
Jul 31 19:27:46 nas01 technitium-dns-server[12206]:    at DnsServerApp.Program.<Main>(System.String[])
Jul 31 19:27:49 nas01 systemd[1]: technitium-dns-server.service: Main process exited, code=dumped, status=6/ABRT
Jul 31 19:27:49 nas01 systemd[1]: technitium-dns-server.service: Failed with result 'core-dump'.
Jul 31 19:27:49 nas01 systemd[1]: technitium-dns-server.service: Consumed 1.658s CPU time over 13.562s wall clock time, 37.9M memory peak.
```
