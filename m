From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: init mergeEqualOptionBy
Date: Wed, 10 Jan 2024 16:03:55 +0000
Message-ID: <256475.c1885142856@nixpkgs.nixlore.dev>
In-Reply-To: <256475@nixpkgs.nixlore.dev>
References: <256475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256475#issuecomment-1885142856
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so we can for instance compare derivations by outPath.

https://github.com/NixOS/nixpkgs/pull/223064#issuecomment-1885118515

Regarding the name, I think it should be `mergeEqualOptionOn`, because this function is analogous to `sortOn` in the type of accepted function.

```
sortOn :: (a -> b) -> List a -> List a
mergeEqualOptionOn :: { project :: a -> b, ... } -> ...
```

Unfortunately the built-in sorting function has the name of what should have been the function for default sorting. In this case the function with the default comparison does have the short name, `mergeEqualOption`, which is good. "By" would look like

```
mergeEqualOptionBy :: { compare :: a -> a -> Bool, ... } -> ...
```

I'm pretty sure we don't need `*By` yet.
`*On` I don't know for sure.
