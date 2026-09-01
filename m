From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curlMinimal: disable some optional dependencies
Date: Tue, 01 Sep 2026 21:09:45 +0000
Message-ID: <553976.rc3908465905@nixpkgs.nixlore.dev>
In-Reply-To: <553976.patch.ae9d4825c05b@nixpkgs.nixlore.dev>
References: <553976@nixpkgs.nixlore.dev> <553976.patch.ae9d4825c05b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553976#discussion_r3908465905
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curl/package.nix b/pkgs/by-name/cu/curl/package.nix
> @@ -3,13 +3,19 @@
> [...]
>      brotliSupport = true;
>      http3Support = true;
>      idnSupport = true;
>      pslSupport = true;
> +    scpSupport = !stdenv.hostPlatform.isSunOS && !stdenv.hostPlatform.isCygwin;
>      zstdSupport = true;
> +
> +    gssSupport = !(curlMinimal.override { gssSupport = true; }).meta.broken;

I'm not a fan of this; while it's DRY, it means the logic is much harder to follow, and it's overloading `curlMinimal.meta.broken`.

I think the definitions of `curl` and `curlMinimal` are backwards, honestly, and it'd make more sense to define `curlMinimal` as being `curl` plus overrides to disable a bunch of features.  That would allow setting `gssSupport` in `curl` according to whether it works, and setting it to `false` unconditionally in `curlMinimal`.  But that might be more of a rewrite than you're interested in doing.

Failing that, my best idea would be adding `curlMinimal.passthru.gssSupported` or similar, then testing that value in both `curlMinimal.meta.broken` and here.

(I see this feedback is more-or-less directly contradicting that from @Scrumplex, which probably underlines the "there's no right answer" here...)
