From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation missing on when to add a warning to aliases
Date: Thu, 02 Apr 2026 22:31:44 +0000
Message-ID: <493853.c4180826501@nixpkgs.nixlore.dev>
In-Reply-To: <493853@nixpkgs.nixlore.dev>
References: <493853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493853#issuecomment-4180826501
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think to use `meta.problems` for aliases we would have to make aliases overrides e.g. like this
> 
> {
>   oldName = new-name.overrideAttrs (prevAttrs: {
>     meta = prevAttrs.meta // {
>       problems = prevAttrs.meta.problems // {
>         alias = { message = "'oldName' has been renamed to/replaced by 'newName'"; };
>       };
>     };
>   };
> 
> I think this is kinda cursed. Do you think it's viable?
> 
> Are there any docs on how to create new problems?

What if aliases file just support it? Like a seperate section for renamed/replaced by for packages. Would this look much better and be more viable?
