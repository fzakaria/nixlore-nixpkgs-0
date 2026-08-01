From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI/eval: include packages ignored by hydra
Date: Sat, 01 Aug 2026 05:09:48 +0000
Message-ID: <441210.c5149927345@nixpkgs.nixlore.dev>
In-Reply-To: <441210@nixpkgs.nixlore.dev>
References: <441210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441210#issuecomment-5149927345
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding some info:

- related PR: https://github.com/NixOS/nixpkgs/pull/482817
- related comment: https://github.com/NixOS/nixpkgs/pull/482817#discussion_r2753956392
- I have seen two ways to not build packages on hydra:
  - using `recurseIntoAttrsWith` with `hydra = false` (used by `emacsPackages`)
  - setting `meta.hydraPlatforms = [ ]` (used by `vimPlugins` and lisp packages)

---

> However there are other scenarios where we may wish to know the "full" rebuild count, or validate all packages still eval, etc. For example, when running nixpkgs-review against a PR or when trusting the `PR/eval` job to sanity check a simple PR.

Another thing I notice from `emacsPackages` is that CI won't request maintainers for review if that package is not built on hydra.
