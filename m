From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llr: init at 4.0.7b3
Date: Mon, 16 Feb 2026 21:27:24 +0000
Message-ID: <491148.rc2814089581@nixpkgs.nixlore.dev>
In-Reply-To: <491148.patch.d383e0977e78@nixpkgs.nixlore.dev>
References: <491148@nixpkgs.nixlore.dev> <491148.patch.d383e0977e78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491148#discussion_r2814089581
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llr/package.nix b/pkgs/by-name/ll/llr/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    description = "LLR is a primality proving program for numbers of the form N = k*b^n +/- 1,
> +  (k < b^n)";
> +    homepage = "http://jpenne.free.fr/index2.html";
> +    maintainers = with lib.maintainers; [ dstremur ];
> +    license = lib.licenses.unfree;
> +    # LLR links against gwnum.a which is part of the proprietary gwnum library,
> +    # making the resulting binary unfree even though the LLR source code itself
> +    # may have different licensing terms.

Looking at https://github.com/ILW8/gwnum, gwnum's license appears to be a modified version of 1-clause BSD where the only change is that the entire second clause is replaced with

> If this software is used to find Mersenne Prime numbers, then
GIMPS will be considered the discoverer of any prime numbers found
and the prize rules at http://mersenne.org/prize.htm will apply.

Is that change alone sufficient for gwnum's license to be considered unfree? I'm certainly willing to accept that the answer is "yes", I was just surprised since I've come across a few circles in which gwnum is considered FOSS without a second though.
