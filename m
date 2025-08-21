From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roslyn-ls: pin net8/9 versions
Date: Thu, 21 Aug 2025 19:36:20 +0000
Message-ID: <435341.c3211843478@nixpkgs.nixlore.dev>
In-Reply-To: <435341@nixpkgs.nixlore.dev>
References: <435341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435341#issuecomment-3211843478
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although, i dont strictly understand why what you changed would have changed it

Well I think the difference is that it was building for 9.0.6 before, and now it's building for 9.0.8.

However, I don't understand why that makes it incompatible.

Your logs show 9.0.5 installed in ~ and 9.0.7 installed in /usr/lib.

```
❯ ./result/bin/Microsoft.CodeAnalysis.LanguageServer --stdio --logLevel=Information --extensionLogDirectory=/tmp
Failed to load /usr/lib/dotnet/shared/Microsoft.NETCore.App/9.0.7/libcoreclr.so, error: libunwind-x86_64.so.8: cannot open shared object file: No such file or directory
Failed to bind to CoreCLR at '/usr/lib/dotnet/shared/Microsoft.NETCore.App/9.0.7/'
Failed to create CoreCLR, HRESULT: 0x80008088
```

This is also strange.  The wrapper should be forcing it to run on dotnet 10.  Could you try:

```
bash -x ./result/bin/Microsoft.CodeAnalysis.LanguageServer --stdio --logLevel=Information --extensionLogDirectory=/tmp
```

?
