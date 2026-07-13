From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: test that all builtins are exported or explicitly excluded
Date: Mon, 13 Jul 2026 00:31:07 +0000
Message-ID: <541081.c4953421484@nixpkgs.nixlore.dev>
In-Reply-To: <541081@nixpkgs.nixlore.dev>
References: <541081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541081#issuecomment-4953421484
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/541081#issuecomment-4953340829 from @emilazy :

> https://github.com/NixOS/nixpkgs/pull/482743#issuecomment-4839548264 is already an issue

Can you explain what the issue is with https://github.com/NixOS/nixpkgs/pull/482743#issuecomment-4839548264?

My interpretation is : "some `builtins` should not be exported as `lib` because some other Nix implementation (such as lix) does not implement some `builtins` that the mainline Nix does", is that correct? 

If that is, that's the other Nix implementation concern, not nixpkgs'
And they should implement the missing `builtins` anyway, as it can be assumed that as soon as it's available in mainline Nix, it could be used anywhere

Also, the current PR reexports the whole `builtins`, not "one by one" with inherit; so there won't be any `missing bultins "name"` error, thus it should never be an issue (I'm guessing that is not the correct interpretation, then?)

But in any case, if some `builtins` really need to be filtered out, and as mentioned in https://github.com/NixOS/nixpkgs/issues/369215#issuecomment-4951619664, we can use `removeAttrs`, which would make exporting libs a blocklist instead of an allowlist
