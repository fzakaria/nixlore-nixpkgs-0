From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnisharp-roslyn: 1.39.14 -> 1.39.15
Date: Wed, 10 Dec 2025 09:04:25 +0000
Message-ID: <469485.c3636061176@nixpkgs.nixlore.dev>
In-Reply-To: <469485@nixpkgs.nixlore.dev>
References: <469485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469485#issuecomment-3636061176
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similarly to https://github.com/NixOS/nixpkgs/pull/463385, package tests fail:

with-no-sdk test logs
```console
spawn OmniSharp

System.TypeInitializationException: The type initializer for 'OmniSharp.Roslyn.Utilities.ShadowCopyAnalyzerAssemblyLoader' threw an exception.
 ---> System.MissingMethodException: Method not found: 'Microsoft.CodeAnalysis.IAnalyzerAssemblyLoaderInternal Mi{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.Stdio.Host","Message":"Starting OmniSharp on Unknown 0.0 (Unknown)"},"Seq":1,"Type":"event"}
crosoft.CodeAnalysis.AnalyzerAssemblyLoader.CreateNonLockingLoader(System.String, System.Collections.Immutable.ImmutableArray`1<Microsoft.CodeAnalysis.IAnalyzerPathResolver>)'.
   at Microsoft.CodeAnalysis.ExternalAccess.OmniSharp.Analyzers.OmnisharpAnalyzerAssemblyLoaderFactory.CreateShadowCopyAnalyzerAssemblyLoader(String baseDirectory)
   at OmniSharp.Roslyn.Utilities.ShadowCopyAnalyzerAssemblyLoader.CreateShadowCopyLoader() in /build/source/src/OmniSharp.Roslyn/Utilities/ShadowCopyAnalyzerAssemblyLoader.cs:line 10
   at OmniSharp.Roslyn.Utilities.ShadowCopyAnalyzerAssemblyLoader..cctor() in /build/source/src/OmniSharp.Roslyn/Utilities/ShadowCopyAnalyzerAssemblyLoader.cs:line 8
   --- End of inner exception stack trace ---
   at OmniSharp.CompositionHostBuilder.<>c.<CreateDefaultServiceProvider>b__6_3(IServiceProvider sp) in /build/source/src/OmniSharp.Host/CompositionHostBuilder.cs:line 140
   at Microsoft.Extensions.DependencyInjection.ServiceLookup.CallSiteRuntimeResolver.VisitFactory(FactoryCallSite factoryCallSite, RuntimeResolverContext context)
   at Microsoft.Extensions.DependencyInjection.ServiceLookup.CallSiteVisitor`2.VisitCallSiteMain(ServiceCallSite callSite, TArgument argument)
   at Microsoft.Extensions.DependencyInjection.ServiceLookup.CallSiteRuntimeResolver.VisitRootCache(ServiceCallSite callSite, RuntimeResolverContext context)
   at Microsoft.Extensions.DependencyInjection.ServiceLookup.CallSiteVisitor`2.VisitCallSite(ServiceCallSite callSite, TArgument argument)
   at Microsoft.Extensions.DependencyInjection.ServiceLookup.CallSiteRuntimeResolver.Resolve(ServiceCallSite callSite, ServiceProviderEngineScope scope)
   at Microsoft.Extensions.DependencyInjection.ServiceProvider.CreateServiceAccessor(ServiceIdentifier serviceIdentifier)
   at System.Collections.Concurrent.ConcurrentDictionary`2.GetOrAdd(TKey key, Func`2 valueFactory)
   at Microsoft.Extensions.DependencyInjection.ServiceProvider.GetService(ServiceIdentifier serviceIdentifier, ServiceProviderEngineScope serviceProviderEngineScope)
   at Microsoft.Extensions.DependencyInjection.ServiceProvider.GetService(Type serviceType)
   at Microsoft.Extensions.DependencyInjection.ServiceProviderServiceExtensions.GetRequiredService(IServiceProvider provider, Type serviceType)
   at Microsoft.Extensions.DependencyInjection.ServiceProviderServiceExtensions.GetRequiredService[T](IServiceProvider provider)
   at OmniSharp.CompositionHostBuilder.Build(String workingDirectory) in /build/source/src/OmniSharp.Host/CompositionHostBuilder.cs:line 49
   at OmniSharp.Stdio.Host..ctor(TextReader input, ISharedTextWriter writer, IOmniSharpEnvironment environment, IServiceProvider serviceProvider, CompositionHostBuilder compositionHostBuilder, ILoggerFactory loggerFactory, CancellationTokenSource cancellationTokenSource) in /build/source/src/OmniSharp.Stdio/Host.cs:line 49
   at OmniSharp.Stdio.Driver.Program.<>c__DisplayClass0_1.<Main>b__1() in /build/source/src/OmniSharp.Stdio.Driver/Program.cs:line 70
   at OmniSharp.CommandLineApplication.<>c__DisplayClass13_0.<OnExecute>b__0() in /build/source/src/OmniSharp.Host/CommandLineApplication.cs:line 98
   at McMaster.Extensions.CommandLineUtils.CommandLineApplication.<>c__DisplayClass143_0.<OnExecute>b__0(CancellationToken _)
   at McMaster.Extensions.CommandLineUtils.CommandLineApplication.ExecuteAsync(String[] args, CancellationToken cancellationToken)
   at McMaster.Extensions.CommandLineUtils.CommandLineApplication.Execute(String[] args)
   at OmniSharp.CommandLineApplication.Execute(String[] args) in /build/source/src/OmniSharp.Host/CommandLineApplication.cs:line 68
   at OmniSharp.Stdio.Driver.Program.<>c__DisplayClass0_0.<Main>b__0() in /build/source/src/OmniSharp.Stdio.Driver/Program.cs:line 84
   at OmniSharp.HostHelpers.Start(Func`1 action) in /build/source/src/OmniSharp.Host/HostHelpers.cs:line 30
expect: spawn id exp3 not open
    while executing
"expect "{\"Event\":\"started\",""
```
