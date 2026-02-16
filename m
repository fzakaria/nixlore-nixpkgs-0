From: "dstremur" <dstremur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llr: init at 4.0.7b3
Date: Mon, 16 Feb 2026 21:33:12 +0000
Message-ID: <491148.rc2814104260@nixpkgs.nixlore.dev>
In-Reply-To: <491148.rc2814089581@nixpkgs.nixlore.dev>
References: <491148@nixpkgs.nixlore.dev> <491148.rc2814089581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491148#discussion_r2814104260
X-GitHub-Login: dstremur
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

If you look at the mprime package, that is the reason why it is unfree. See
```
# Unfree, because of a license requirement to share prize money if you find
# a suitable prime. http://www.mersenne.org/legal/#EULA
```
