From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deno
Date: Thu, 30 Apr 2026 14:58:45 +0000
Message-ID: <511900.c4353553981@nixpkgs.nixlore.dev>
In-Reply-To: <511900@nixpkgs.nixlore.dev>
References: <511900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511900#issuecomment-4353553981
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to everyone that's affected. I introduced building rusty_v8 from source, which somehow caused all this mess. Unfortunately, these check-time failures on deno never happened in the 30 to 40 local builds I did, only Hydra somehow triggers/faces them.
I found out that Alpine [disables](https://gitlab.alpinelinux.org/alpine/aports/-/blob/master/community/deno/APKBUILD#L79) the checks altogether since a year. And that is obviously the quick way out, as (almost) all build failures in hydra occur in the deno tests.
At least, in nixpkgs are now successful builds: https://hydra.nixos.org/eval/1824908?filter=deno&compare=1824861&full=#tabs-now-succeed.

In the meantime, I tried to use the system libcxx with `use_custom_libcxx=false`, which I previously did on rusty-v8 145.0.0, but fails now.
I also noticed that many repeating build warnings can be disabled with `hardeningDisable = [ "libcxxhardeningfast" ];`, but I'm unsure what the cxx hardening is without this line (if the default v8 or nixpkgs flag takes precedence). IIUC, the default of rusty-v8 for release builds is to enable the cxx hardening and set it to "extensive".
There is also some other stuff to clean up, and I want to try to de-vendor some other, more accessible libraries. So we will see some rebuilds soon enough and learn how frequent these build failures are.
