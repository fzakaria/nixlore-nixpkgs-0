From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet: november 2026 releases
Date: Tue, 17 Nov 2026 15:44:29 +0000
Message-ID: <586420.c6952951688@nixpkgs.nixlore.dev>
In-Reply-To: <586420@nixpkgs.nixlore.dev>
References: <586420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586420#issuecomment-6952951688
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure whether to actually implement the flags, or just patch the tool to silently ignore them. I'll probably start with the later and see if anything breaks.

I resolved this by including a hack in the sigtool fork (the one used only in dotnet) that ignores all unsupported `preserve-metadata` flags, so none of these flags will have an effect:

`--preserve-metadata=requirements,runtime,launch-constraints,library-constraints`

I don't really understand the consequences of this.  The original change adding the flags seems to be:

https://github.com/dotnet/dotnet/pull/10197
