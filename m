From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnisharp-roslyn: 1.39.14 -> 1.39.15
Date: Thu, 20 Nov 2025 09:53:22 +0000
Message-ID: <463385.c3556961974@nixpkgs.nixlore.dev>
In-Reply-To: <463385@nixpkgs.nixlore.dev>
References: <463385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463385#issuecomment-3556961974
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update breaks our tests:
```console
with-8.0.416-sdk> building '/nix/store/ylnwbh3w87pl91mfb3b7pyw6imkzdr4p-with-8.0.416-sdk.drv'
with-8.0.416-sdk> spawn OmniSharp
with-8.0.416-sdk> System.TypeInitializationException: The type initializer for 'OmniSharp.Roslyn.Utilities.ShadowCopyAnalyzerAssemblyLoader' threw an exception.
with-8.0.416-sdk>  ---> System.MissingMethodException: Method not found: 'Microsoft.CodeAnalysis.IAnalyzerAssemblyLoaderInternal Mi{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.Stdio.Host","Message":"Starting OmniSharp on Unknown 0.0 (Unknown)"},"Seq":1,"Type":"event"}
with-8.0.416-sdk> crosoft.CodeAnalysis.AnalyzerAssemblyLoader.CreateNonLockingLoader(System.String, System.Collections.Immutable.ImmutableArray`1<Microsoft.CodeAnalysis.IAnalyzerPathResolver>)'.
with-8.0.416-sdk>    at Microsoft.CodeAnalysis.ExternalAccess.OmniSharp.Analyzers.OmnisharpAnalyzerAssemblyLoaderFactory.CreateShadowCopyAnalyzerAssemblyLoader(String baseDirectory)
with-8.0.416-sdk>    at OmniSharp.Roslyn.Utilities.ShadowCopyAnalyzerAssemblyLoader.CreateShadowCopyLoader() in /build/source/src/OmniSharp.Roslyn/Utilities/ShadowCopyAnalyzerAssemblyLoader.cs:line 10
with-8.0.416-sdk>    at OmniSharp.Roslyn.Utilities.ShadowCopyAnalyzerAssemblyLoader..cctor() in /build/source/src/OmniSharp.Roslyn/Utilities/ShadowCopyAnalyzerAssemblyLoader.cs:line 8
with-8.0.416-sdk>    --- End of inner exception stack trace ---
with-8.0.416-sdk>    at OmniSharp.CompositionHostBuilder.<>c.<CreateDefaultServiceProvider>b__6_3(IServiceProvider sp) in /build/source/src/OmniSharp.Host/CompositionHostBuilder.cs:line 140
with-8.0.416-sdk>    at Microsoft.Extensions.DependencyInjection.ServiceLookup.CallSiteRuntimeResolver.VisitFactory(FactoryCallSite factoryCallSite, RuntimeResolverContext context)
with-8.0.416-sdk>    at Microsoft.Extensions.DependencyInjection.ServiceLookup.CallSiteVisitor`2.VisitCallSiteMain(ServiceCallSite callSite, TArgument argument)
with-8.0.416-sdk>    at Microsoft.Extensions.DependencyInjection.ServiceLookup.CallSiteRuntimeResolver.VisitRootCache(ServiceCallSite callSite, RuntimeResolverContext context)
with-8.0.416-sdk>    at Microsoft.Extensions.DependencyInjection.ServiceLookup.CallSiteVisitor`2.VisitCallSite(ServiceCallSite callSite, TArgument argument)
with-8.0.416-sdk>    at Microsoft.Extensions.DependencyInjection.ServiceLookup.CallSiteRuntimeResolver.Resolve(ServiceCallSite callSite, ServiceProviderEngineScope scope)
with-8.0.416-sdk>    at Microsoft.Extensions.DependencyInjection.ServiceProvider.CreateServiceAccessor(ServiceIdentifier serviceIdentifier)
with-8.0.416-sdk>    at System.Collections.Concurrent.ConcurrentDictionary`2.GetOrAdd(TKey key, Func`2 valueFactory)
with-8.0.416-sdk>    at Microsoft.Extensions.DependencyInjection.ServiceProvider.GetService(ServiceIdentifier serviceIdentifier, ServiceProviderEngineScope serviceProviderEngineScope)
with-8.0.416-sdk>    at Microsoft.Extensions.DependencyInjection.ServiceProvider.GetService(Type serviceType)
with-8.0.416-sdk>    at Microsoft.Extensions.DependencyInjection.ServiceProviderServiceExtensions.GetRequiredService(IServiceProvider provider, Type serviceType)
with-8.0.416-sdk>    at Microsoft.Extensions.DependencyInjection.ServiceProviderServiceExtensions.GetRequiredService[T](IServiceProvider provider)
with-8.0.416-sdk>    at OmniSharp.CompositionHostBuilder.Build(String workingDirectory) in /build/source/src/OmniSharp.Host/CompositionHostBuilder.cs:line 49
with-8.0.416-sdk>    at OmniSharp.Stdio.Host..ctor(TextReader input, ISharedTextWriter writer, IOmniSharpEnvironment environment, IServiceProvider serviceProvider, CompositionHostBuilder compositionHostBuilder, ILoggerFactory loggerFactory, CancellationTokenSource cancellationTokenSource) in /build/source/src/OmniSharp.Stdio/Host.cs:line 49
with-8.0.416-sdk>    at OmniSharp.Stdio.Driver.Program.<>c__DisplayClass0_1.<Main>b__1() in /build/source/src/OmniSharp.Stdio.Driver/Program.cs:line 70
with-8.0.416-sdk>    at OmniSharp.CommandLineApplication.<>c__DisplayClass13_0.<OnExecute>b__0() in /build/source/src/OmniSharp.Host/CommandLineApplication.cs:line 98
with-8.0.416-sdk>    at McMaster.Extensions.CommandLineUtils.CommandLineApplication.<>c__DisplayClass143_0.<OnExecute>b__0(CancellationToken _)
with-8.0.416-sdk>    at McMaster.Extensions.CommandLineUtils.CommandLineApplication.ExecuteAsync(String[] args, CancellationToken cancellationToken)
with-8.0.416-sdk>    at McMaster.Extensions.CommandLineUtils.CommandLineApplication.Execute(String[] args)
with-8.0.416-sdk>    at OmniSharp.CommandLineApplication.Execute(String[] args) in /build/source/src/OmniSharp.Host/CommandLineApplication.cs:line 68
with-8.0.416-sdk>    at OmniSharp.Stdio.Driver.Program.<>c__DisplayClass0_0.<Main>b__0() in /build/source/src/OmniSharp.Stdio.Driver/Program.cs:line 84
with-8.0.416-sdk>    at OmniSharp.HostHelpers.Start(Func`1 action) in /build/source/src/OmniSharp.Host/HostHelpers.cs:line 30
with-8.0.416-sdk> expect: spawn id exp3 not open
with-8.0.416-sdk>     while executing
with-8.0.416-sdk> "expect "{\"Event\":\"started\",""
```
Also we should add a dotnet 10 test.
