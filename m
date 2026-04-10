From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Fri, 10 Apr 2026 19:54:09 +0000
Message-ID: <506700.rc3066457709@nixpkgs.nixlore.dev>
In-Reply-To: <506700.rc3053267895@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev> <506700.rc3053267895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#discussion_r3066457709
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix

I can see now why `lib.extendMkDerivation` would make all of this a lot better. I expect post 26.11, `buildTeXEnv` will become a private function that takes a single arguments `formatsOf` or similar, and that is never exposed to the user. The rest (`withPackages`, etc) will be implemented with `overrideAttrs`, and stuff like `withDocs` will quietly move back to `passthru` using the tricks that you mentioned.

Anyway, back to 26.05. I have done a further pass using the LSP and discovered I forgot to use `finalAttrs.passthru.__fromCombineWrapper`. Now I can confirm that all of the args are never used directly, but only via `finalAttrs.passthru`, except for `__formatsOf` which cannot be overridden by design. I'll mark this as resolved if that's ok.
