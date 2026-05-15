From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: 2.0.1.19 -> 2.1.1.4
Date: Fri, 15 May 2026 12:21:25 +0000
Message-ID: <516773.c4459699648@nixpkgs.nixlore.dev>
In-Reply-To: <516773@nixpkgs.nixlore.dev>
References: <516773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516773#issuecomment-4459699648
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the underlying problem with the dependencies.  When I remove the nuget.config hack, fetch-deps fails:

```
Finished dotnetConfigureHook
configurePhase completed in 37 seconds
couldn't find avalonia 11.3.12-cibuild0004211-alpha
jq: parse error: Unfinished JSON term at EOF at line 12, column 0
```

The restore itself is working properly, but nuget-to-json gets run in the root of the project, and needs a nuget.config that can find all the packages.  I'll see if I can think of a way to improve that, but the hack should work for now.
