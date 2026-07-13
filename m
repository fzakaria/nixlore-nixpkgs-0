From: "Ghastrum" <Ghastrum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torlink: init at 1.4.1
Date: Mon, 13 Jul 2026 14:06:55 +0000
Message-ID: <537974.c4958822843@nixpkgs.nixlore.dev>
In-Reply-To: <537974@nixpkgs.nixlore.dev>
References: <537974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537974#issuecomment-4958822843
X-GitHub-Login: Ghastrum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am getting a hash mismatch for libdatachannel-build-deps:
> 
> ```
> 
> error: hash mismatch in fixed-output derivation '/nix/store/havxn0irdjpdr6cbcjj7qfqhfx4kqhyn-libdatachannel-build-deps.drv':
> 
>            likely URL: (unknown)
> 
>             specified: sha256-Haj527mURO7NAy3Xms7LEVvAKm314LDP2IeAYFYKMpw=
> 
>                   got: sha256-1Rr9ZMugV9ac+EpELJNLei43W8jdxfvnT9/FEyXTrd0=
> 
>         expected path: /nix/store/kd1hna62jnbxf2rqrm1377q10snqw1yw-libdatachannel-build-deps
> 
>              got path: /nix/store/nq1rngga0k6j2sh50fd1iybq2vb89nh4-libdatachannel-build-deps
> 
> ```
> 
> are there any impurities in the source?
 
Both cmake-js and node-addon-api does not have package-lock.json. Oversight on my part, sorry for that.

I won't be home until late today. Hopefully I can make a push in like 10 hours, otherwise it'll wait for tomorrow.

I'll generate a package.json and create a lockfile, copy to build directory and do a clean install. That should resolve the hash mismatch.
