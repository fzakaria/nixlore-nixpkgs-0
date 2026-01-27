From: "svenvanheugten" <svenvanheugten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet10: not possible to run dotnet9 projects (can't find net core app 9)
Date: Tue, 27 Jan 2026 19:29:01 +0000
Message-ID: <464575.c3807105043@nixpkgs.nixlore.dev>
In-Reply-To: <464575@nixpkgs.nixlore.dev>
References: <464575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464575#issuecomment-3807105043
X-GitHub-Login: svenvanheugten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found that the  `DOTNET_ROOT_X64` work-around doesn't work for `dotnet test`, probably because  `vstest` [actively overwrites it with `VSTEST_DOTNET_ROOT_PATH`](https://github.com/microsoft/vstest/blob/be6868327379f3553b4bbd838d33b2f75f69ee79/src/Microsoft.TestPlatform.TestHostProvider/Hosting/DotnetTestHostManager.cs#L254) (regardless of whether it was already set), which [is always derived from `MuxerPath`](https://github.com/dotnet/sdk/blob/50606ee03d2861371b42ea8fd1566c1d8c94869b/src/Cli/dotnet/Commands/Test/VSTest/VSTestForwardingApp.cs#L50) (which, as pointed out [here](https://github.com/NixOS/nixpkgs/issues/464575#issuecomment-3587227557), now points to the `dotnet-sdk_10` package, rather than the combined one).
