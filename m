From: "LazyStability" <LazyStability@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Passage: Add plugin passthru
Date: Sun, 05 Jul 2026 10:05:33 +0000
Message-ID: <524417.c4885627344@nixpkgs.nixlore.dev>
In-Reply-To: <524417@nixpkgs.nixlore.dev>
References: <524417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524417#issuecomment-4885627344
X-GitHub-Login: LazyStability
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I did the extension passthru as asked and confirmed both pass and passage worked with the otp plugin.


> You already can trivially achieve ability to use different age implementations that might differ in naming such as rage.
> 
> passage.override {
>   age = writeShellScriptBin "my-age-shim" ''
>   '';
> }

I have thought about this again and from my point of view this is bad ux. To arrive at this fix, a user would first overwrite the package with `passage.override{ age = rage;}` try to build it, which would work and only notice when he tries to execute the package at which point he creates the shim.
It seems like needless friction to me, especially since the fix is one line.
