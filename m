From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: fix runtime on .NET 8
Date: Wed, 18 Feb 2026 03:25:31 +0000
Message-ID: <491267.c3918331986@nixpkgs.nixlore.dev>
In-Reply-To: <491267@nixpkgs.nixlore.dev>
References: <491267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491267#issuecomment-3918331986
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kini That's good context from @zeromind, thanks for checking.

I think the safest path is to stay on B8293 and just try and fix the .NET version problem. Patch the `runtimeconfig.json` to allow roll-forward to .NET 8/10, or use `dotnet-runtime_6` if we're okay with marking it insecure. Smallest possible change.

Also, since you have a line to the dev via IRC, would it be worth asking if they'd be able to open source AVD3AniDBModule? That's the only closed-source piece. If it were MIT like the rest, we could build the whole thing from source and drop `unfree` entirely.

EDIT: I got `runtimeconfig.json` patching to work.
