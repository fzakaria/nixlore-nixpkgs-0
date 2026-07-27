From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/systemd-lib: remove optionalAttrs chain
Date: Mon, 27 Jul 2026 19:45:52 +0000
Message-ID: <542083.c5096009234@nixpkgs.nixlore.dev>
In-Reply-To: <542083@nixpkgs.nixlore.dev>
References: <542083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542083#issuecomment-5096009234
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think we’re going to need a `lib.optionalAttr` at this point if we want to enshrine this as an idiom beyond core parts of the codebase. The explicit form is really verbose/unintuitive/ugly.
> 
> You mean [`lib.optionalDrvAttr`](https://noogle.dev/f/lib/optionalDrvAttr/) which does _exactly_ this?

That's slightly different.
```nix
let
  pred = false;
in
{
  ${if pred then "foo" else null} = 5;
}
== {}
```
That function only applies to derivations, while null attribute names apply to all attribute sets.
