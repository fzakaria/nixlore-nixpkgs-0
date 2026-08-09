From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add enableFIPS feature
Date: Sun, 09 Aug 2026 17:32:15 +0000
Message-ID: <453273.c5232805498@nixpkgs.nixlore.dev>
In-Reply-To: <453273@nixpkgs.nixlore.dev>
References: <453273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453273#issuecomment-5232805498
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for my delayed response.
> 
> > I'll remove the reference to openssl 3.1.2 in all-packages.nix. I'm also fine with marking openssl-fips (v3.1.2) as insecure.
> 
> [pkgs/README.md](https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package) explicitly advise against introducing new packages with known vulnerabilities.
> 
> Here are some possible ways that you could push this:
> 
> 1. Maintain a properly patched OpenSSL 3.3.6 in Nixpkgs and keep its security patches up-to-date.
>    
>    * You will likely become a maintainer of the poenssl 3.3.6 package responsible for updating the patches.
>    * Ontroducing a new openssl version requires areement from current maintainers and the @NixOS/security-review team.
> 2. Maintain them out-of-tree (probably inside a flake under your control), and optionally implement mechanisms on the Nixpkgs side to facillitate such down-stream usage.
>    
>    * We coul discuss about what to include.
>      E.g., implement the `enableFIPS` logic here and the actual package in the downstream flake.
> 3. Implement the `enableFIPS` logic here and expect the operators to construct working packages.
>    
>    * The change would bw challenging to test and require sophisticated test logic maintainers can run easily.

The fips certification / validation is for the fips provider, not for the full openssl AFAIK.

Openssl has a paragraph about using the fips provider (3.1) with newer openssl versions: https://docs.openssl.org/3.3/man7/fips_module/. Through this ANY openssl version may get fips enabled with a certified / validated provider. Compilation of 3.1 may become an non-exposed Implementation detail and the provider can get copied

> If you require FIPS-approved functionality, it is essential to build your FIPS provider using one of the validated versions listed there. Normally, it is possible to utilize a FIPS provider constructed from one of the validated versions alongside libcrypto and libssl compiled from any release within the same major release series. This flexibility enables you to address bug fixes and CVEs that fall outside the FIPS boundary.
