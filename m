From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] lib.types.mkOptionType: add support for extensibility
Date: Fri, 03 Oct 2025 14:25:43 +0000
Message-ID: <447536.r3299283686@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536#pullrequestreview-3299283686
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I also often encounter the problem that types often need to refer the their own properties; such as the `check` or `name`.
So from that perspective i like having something like `self`. 

I couldn't find a test where an extended-type is type-merged with a non-extended type.
For example
```
modules = [
{
   options.foo = mkOption { type = lib.types.str.extend (final: prev: { check = # custom check; 
}
}
{
   options.foo = mkOption { type = lib.types.str: };
}
]
```

Also: Have you tested with the example from the issue? Might be good to add both as a test
