From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] localstack: 4.13.0 -> 2026.8.2
Date: Mon, 09 Nov 2026 17:38:21 +0000
Message-ID: <582741.c6747032221@nixpkgs.nixlore.dev>
In-Reply-To: <582741@nixpkgs.nixlore.dev>
References: <582741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582741#issuecomment-6747032221
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @nolith, appreciate the review. 🙏 

> I'm not a localstack user, so cannot really test it myself.
> 
> GIven the new cli sourcedoe isn't available anymore I think the metadata must be updated.

This CLI is essentially a cut-down version of the old one from our [open source repo](https://github.com/localstack/localstack), and it is a transitional package that works exactly as before, without depending on an essentially non-free component (`localstack-ext`), and an additional message suggesting the new replacement (`lstk`, also available here in `nixpkgs`).

Why bother updating here if there's not a useful difference, then? Well, the old version currently in nixpkgs doesn't even build at this point due to python major version or other ecosystem changes, so I thought I'd update things here to avoid regressions and keep the tool working for users.

There's isn't a public repo for this cut-down code, but I'll see if I can share one, so that the tool needn't be considered relicenced and disappear into `nonfree`. Otherwise we might as well remove the tool completely, which is a pain for existing users.

> I'm also unsure about folks running a version pinned localstack, will the new cli support them or break?

It'd keep working just the same indefinitely. For those using the absolute latest localstack version, there will likely come a time when they will want/need the replacement `lstk` instead. (Also open source.)
