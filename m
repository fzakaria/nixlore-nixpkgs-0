From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet-sdk: add withWorkloads support
Date: Sat, 18 Apr 2026 23:27:44 +0000
Message-ID: <498033.c4274766752@nixpkgs.nixlore.dev>
In-Reply-To: <498033@nixpkgs.nixlore.dev>
References: <498033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498033#issuecomment-4274766752
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been doing some work on this, and one problem I've found is that the sdk builtin manifests are quite out of date.  For example all the 9.0 SDKs seem to include the first version of:

https://www.nuget.org/packages/Microsoft.NET.Sdk.Android.Manifest-9.0.100

which is quite old now.

Another problem is that not all the workloads come from the same band:

```
$ workload search version 9.0.313
Workload manifest ID                               Manifest feature band      Manifest Version
----------------------------------------------------------------------------------------------
microsoft.net.workload.emscripten.current          9.0.100                    9.0.15
microsoft.net.workload.emscripten.net6             9.0.100                    9.0.15
microsoft.net.workload.emscripten.net7             9.0.100                    9.0.15
microsoft.net.workload.emscripten.net8             9.0.100                    9.0.15
microsoft.net.sdk.android                          9.0.100                    35.0.105
microsoft.net.sdk.ios                              9.0.100                    26.2.9008
microsoft.net.sdk.maccatalyst                      9.0.100                    26.2.9008
microsoft.net.sdk.macos                            9.0.100                    26.2.9008
microsoft.net.sdk.maui                             9.0.100                    9.0.120
microsoft.net.sdk.tvos                             9.0.100                    26.2.9008
microsoft.net.workload.mono.toolchain.current      9.0.100                    9.0.15
microsoft.net.workload.mono.toolchain.net6         9.0.100                    9.0.15
microsoft.net.workload.mono.toolchain.net7         9.0.100                    9.0.15
microsoft.net.workload.mono.toolchain.net8         9.0.100                    9.0.15
microsoft.net.sdk.aspire                           8.0.100                    8.2.2
```

(see the last one)
