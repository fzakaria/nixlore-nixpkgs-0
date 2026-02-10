From: "thisisvolatile" <thisisvolatile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains.rider: wrong `dotnet-sdk` version is linked to be used as the `Rider.Backend` runtime
Date: Tue, 10 Feb 2026 11:38:19 +0000
Message-ID: <489048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489048
X-GitHub-Login: thisisvolatile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Rider works slowly, many assembly load exceptions are thrown in the logs (reported as [RIDER-135335](https://youtrack.jetbrains.com/issue/RIDER-135335))

### Steps to reproduce

Install Rider version 2025.3.1 from the package, run it with Roslyn support enabled.

### Expected behaviour

Rider should run normally.

### Screenshots

_No response_

### Relevant log output

```console
Rider log:

10:28:48.241 |V| ProblemsViewDiagnosticsCollector| Roslyn Host:93     | [Warning] Failed to create provider 'Microsoft.CodeAnalysis.CSharp.NetAnalyzers:CSharpOverrideEqualsAndOperatorEqualsOnValueTypesFixer': Could not load file or assembly 'System.Composition.AttributedModel, Version=10.0.0.2, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a'. The system cannot find the file specified.

Could not load file or assembly 'System.Composition.AttributedModel, Version=10.0.0.2, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a'. The system cannot find the file specified.

--- EXCEPTION #1/1 [FileNotFoundException]
Message = “Could not load file or assembly 'System.Composition.AttributedModel, Version=10.0.0.2, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a'. The system cannot find the file specified.”
FileNotFound_FileName = “System.Composition.AttributedModel, Version=10.0.0.2, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a”
StackTraceString = “
  at System.ModuleHandle.ResolveType(QCallModule module, Int32 typeToken, IntPtr* typeInstArgs, Int32 typeInstCount, IntPtr* methodInstArgs, Int32 methodInstCount, ObjectHandleOnStack type) in ResolveType.il:line IL_0000 mvid B897
     at System.ModuleHandle.ResolveType(QCallModule module, Int32 typeToken, IntPtr* typeInstArgs, Int32 typeInstCount, IntPtr* methodInstArgs, Int32 methodInstCount, ObjectHandleOnStack type) in ResolveType.il:line IL_0000 mvid B897
     at System.ModuleHandle.ResolveTypeHandle(Int32 typeToken, RuntimeTypeHandle[] typeInstantiationContext, RuntimeTypeHandle[] methodInstantiationContext) in ResolveTypeHandle.il:line IL_00A5 mvid B897
     at System.Reflection.RuntimeModule.ResolveType(Int32 metadataToken, Type[] genericTypeArguments, Type[] genericMethodArguments) in ResolveType.il:line IL_008A mvid B897
     at System.Reflection.CustomAttribute.AddCustomAttributes(ListBuilder`1& attributes, RuntimeModule decoratedModule, Int32 decoratedMetadataToken, RuntimeType attributeFilterType, Boolean mustBeInheritable, ListBuilder`1 derivedAttributes) in AddCustomAttributes.il:line IL_0000 mvid B897
     at System.Reflection.CustomAttribute.GetCustomAttributes(RuntimeModule decoratedModule, Int32 decoratedMetadataToken, Int32 pcaCount, RuntimeType attributeFilterType) in GetCustomAttributes.il:line IL_0008 mvid B897
     at JetBrains.Roslyn.Worker.Features.Analyzers.Impl.Instances.Providers.ProvidersLoader`2.CreateExtensions(AnalyzerFileReference analyzerFileReference, String language, GetLanguageDelegate getLanguage, List`1& errors) in CreateExtensions.il:line IL_0034 mvid 5D1E
”
ExceptionPath = Root
ClassName = System.IO.FileNotFoundException
HResult = COR_E_FILENOTFOUND=E_FILENOTFOUND=WIN32_ERROR_FILE_NOT_FOUND=80070002
Source = System.Private.CoreLib
Data.ThreadLocalDebugInfo = “
  endpoint `RoslynWorker.RoslynModel.projectModel.$.applyChanges` (2940419190058423108)
   -> Scheduler: 'RoslynWorkerScheduler' on thread `MainThread:1`
”
```

### Additional context

Hey! I come from the Rider team over at JetBrains and the suggested solution from our side would be to scan for the version of the `dotnet-sdk` that is shipped with the product (`ls lib/ReSharperHost/linux-*/sdk`) -- and then replacing it with the matching version of the `dotnet-sdk` from the nix store. This way both the nix-ness of the package and the correctness of Rider's functioning could be preserved.

If you have any questions to us regarding the Rider distribution, please don't hesitate to ask.

For more context please also read [comments starting with this one on our YouTrack](https://youtrack.jetbrains.com/issue/RIDER-135335/Rider-is-extremly-slow-when-second-instance-is-opened#focus=Comments-27-13310222.0-0)

Thanks!

### System metadata

Didn't get it attached to the report, sorry. Checked the stable (25.11), unstable (26.05), and master versions of nix packages, and all exibit this bug with Rider 2025.3.1. The runtime used in those versions is `dotnetCorePackages.sdk_10_0-source`.

### Notify maintainers

@raphaelr @edwtjo @leona-ya @theCapypara @thiagokokada @jamesward

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/489048
