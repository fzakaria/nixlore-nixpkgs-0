From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet-sdk: crashes at startup on macOS 26.4.1 (SIGABRT in ICU locale code)
Date: Tue, 21 Apr 2026 12:33:44 +0000
Message-ID: <512070.c4288551303@nixpkgs.nixlore.dev>
In-Reply-To: <512070@nixpkgs.nixlore.dev>
References: <512070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512070#issuecomment-4288551303
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only have access to the community builder, which is on 26.4.0 at the moment.  Would you mind confirming that the source-built and binary packages fail in the same way?

I'm not sure if the `version` test will reproduce this.  If so, it would be:

```
dotnetCorePackages.sdk_8_0.tests.version
dotnetCorePackages.sdk_8_0-bin.tests.version
```

If not, you could use another test like:

```
dotnetCorePackages.sdk_8_0.tests.console.cs.run
dotnetCorePackages.sdk_8_0-bin.tests.console.cs.run
```

Assuming they do fail in the same way, could you also test `sdk_9_0`, `sdk_10_0`, `sdk_11_0`?

Thanks
