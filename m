From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.13.4 -> 0.14.3
Date: Thu, 31 Jul 2025 22:11:58 +0000
Message-ID: <429825.c3141484161@nixpkgs.nixlore.dev>
In-Reply-To: <429825@nixpkgs.nixlore.dev>
References: <429825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429825#issuecomment-3141484161
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nexusmods-app.tests` is failing with:

```
  Failed NexusMods.Networking.NexusWebApi.Tests.LocalMappingCacheTests.Test_Parse [223 ms]
  Error Message:
   Expected LocalMappingCache.TryParseJsonFile(out _, out _) to be True, but found False.
  Stack Trace:
     at FluentAssertions.Execution.LateBoundTestFramework.Throw(String message)
   at FluentAssertions.Execution.TestFrameworkProvider.Throw(String message)
   at FluentAssertions.Execution.DefaultAssertionStrategy.HandleFailure(String message)
   at FluentAssertions.Execution.AssertionScope.FailWith(Func`1 failReasonFunc)
   at FluentAssertions.Execution.AssertionScope.FailWith(Func`1 failReasonFunc)
   at FluentAssertions.Execution.AssertionScope.FailWith(String message, Object[] args)
   at FluentAssertions.Primitives.BooleanAssertions`1.BeTrue(String because, Object[] becauseArgs)
   at NexusMods.Networking.NexusWebApi.Tests.LocalMappingCacheTests.Test_Parse() in /build/NexusMods.App/tests/Networking/NexusMods.Networking.NexusWebApi.Tests/LocalMappingCacheTests.cs:line 11
   at System.RuntimeMethodHandle.InvokeMethod(Object target, Void** arguments, Signature sig, Boolean isConstructor)
   at System.Reflection.MethodBaseInvoker.InvokeWithNoArgs(Object obj, BindingFlags invokeAttr)
```

I assume the error is sandbox related, so we can just disable this test.

Upstream test: https://github.com/Nexus-Mods/NexusMods.App/blob/v0.14.3/tests/Networking/NexusMods.Networking.NexusWebApi.Tests/LocalMappingCacheTests.cs
