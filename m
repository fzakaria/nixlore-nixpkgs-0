From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/trivial: keep other attributes of `f` in `setFunctionArgs`
Date: Sat, 25 Oct 2025 06:50:00 +0000
Message-ID: <455340.rc2462618422@nixpkgs.nixlore.dev>
In-Reply-To: <455340.rc2462070419@nixpkgs.nixlore.dev>
References: <455340@nixpkgs.nixlore.dev> <455340.rc2462070419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455340#discussion_r2462618422
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -1004,11 +1004,18 @@ in
> [...]
>      : 2\. Function argument
>    */
> -  setFunctionArgs = f: args: {
> -    # TODO: Should we add call-time "type" checking like built in?
> -    __functor = self: f;
> -    __functionArgs = args;
> -  };
> +  setFunctionArgs =

Of course. As I understand it, `__functor` is typically used when an attrset can be called as a function while preserving its attrset properties.

For example, the attrset `foo`, which allows easily incrementing `val`, had some issues with `setFunctionArgs` before this change:
 
```nix
foo = {
  val = 1;
  __functor = self: attrs: self // {val=self.val+attrs.add;};
}
=> «repeated»

foo.val
=> 1

bar = foo {add=2;} {add=-5;}
=> {
  __functor = «lambda __functor @ «string»:1:27»;
  val = -2;
}

bar.val
=> -2

eric = lib.setFunctionArgs foo { add = false; }
=> {
  __functionArgs = { add = false; };
  __functor = «lambda __functor @ /nix/store/3mpwmcgcjld1jxr5r0allm3c0qkxvcfx-source/lib/trivial.nix:1009:17»;
}

eric.val
# the original attrset field became inaccessible. I consider this a problem.
=> error: attribute 'val' missing

eric.__functionArgs
=> { add = false; }

bar' = eric {add=2;} {add=-5;}
=> {
  __functor = «lambda __functor @ «string»:1:27»;
  val = -2;
}

bar'.__functionArgs
# `__functionArgs` disappeared because of the original `a.__functor`, which returns `self // ...`.
=> error: attribute '__functionArgs' missing
```

But after the change:

```nix
foo = {
  val = 1;
  __functor = self: attrs: self // {val=self.val+attrs.add;};
}
=> «repeated»

eric = lib.setFunctionArgs foo { add = false; }
=> {
  __functionArgs = { add = false; };
  __functor = «lambda __functor @ «string»:1:27»;
  val = 1;
}

eric.val
# the first issue is fixed.
=> 1

bar' = eric {add=2;} {add=-5;}
=> {
  __functionArgs = { add = false; };
  __functor = «lambda __functor @ «string»:1:27»;
  val = -2;
}

bar'.__functionArgs
# the second issue is also fixed.
=> { add = false; }
```
