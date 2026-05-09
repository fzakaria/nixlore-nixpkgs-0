From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Sat, 09 May 2026 05:47:15 +0000
Message-ID: <514876.rc3212559769@nixpkgs.nixlore.dev>
In-Reply-To: <514876.rc3211153233@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.rc3211153233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3212559769
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +          lrs
> +          mathicgb
> +          msolve
> +          nauty
> +          normaliz
> +          openssl
> +          singular
> +          topcom

**Regarding the first three:**
- `mathicgb` isn't used.  I thought maybe it wouldn't hurt to add (in case [`MGBInterface.m2`](https://github.com/Macaulay2/M2/blob/7cf7d9bc067b5d8e0292a634abf14640d30b6311/M2/Macaulay2/packages/undistributed-packages/MGBInterface.m2) ever graduates from "experimental"), but removing it now is the better approach.
- `openssl` is *very* subtly used (as mentioned [here](https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3212478372)), with almost no documentation/explanation apart from the source itself.
- I don't think `singular` is every used directly, either

**Regarding the last one:**
I don't use `R` very often, and I thought the intersection of people using `Macaulay2` and `R` at the same time is pretty small (ironically, there are quite a few such people in my department, but I think that's an anomaly).  The only thing to note is that if `R` isn't there, then `M2 --check 3` will fail because it will try to test `RInterface.m2` (this happened to me, which led to me removing it in the first place).  In the name of completeness, maybe it's better to include.
