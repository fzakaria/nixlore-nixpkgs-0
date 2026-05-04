From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Mon, 04 May 2026 07:29:13 +0000
Message-ID: <506700.c4369054964@nixpkgs.nixlore.dev>
In-Reply-To: <506700@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#issuecomment-4369054964
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OfBorg failed to build something, but the logs show no actual error whatsoever, and the failure is from the least complicated derivation (fonts.conf). On my x86 Darwin, texliveFullWithDocs builds fine, same for all tests in test.texlive. Not sure what's going on. Can somebody test this on Linux? Or is it just a timeout? Half of the texdoc containers are not in the binary cache after all (I am actually surprised half of them _are_ in the cache!).
> 
> ```
> Error: Cannot build '/nix/store/i45c858w2r0z3m3gplpprbh0d9zjx6ch-fonts.conf.drv'.
>        Reason: 1 dependency failed.
>        Output paths:
>          /nix/store/ma0prha35zpkj6dcsx1ygp00vsfhgh9g-fonts.conf
> ```

It fails to download some texlive source packages. It might be worth investigating if the URL is still relevant after this change.
It could also result from transient networking issues, which was fine.
