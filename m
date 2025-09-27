From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] turingplus: init at 6.2.1, opentxl: init at 11.3.7
Date: Sat, 27 Sep 2025 20:50:29 +0000
Message-ID: <446211.rc2384323805@nixpkgs.nixlore.dev>
In-Reply-To: <446211.patch.b4bd28b16031@nixpkgs.nixlore.dev>
References: <446211@nixpkgs.nixlore.dev> <446211.patch.b4bd28b16031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446211#discussion_r2384323805
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentxl/package.nix b/pkgs/by-name/op/opentxl/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  postPatch = ''
> +    # Replace hardcoded /bin/rm in various files
> +    find . -type f -exec sed -i 's#/bin/rm#rm#g' {} +
> +  '';
> +
> +  buildPhase = ''
> +    make csrc

Usually when you override a full `*phase` each phase has a pre-hook and post-hook. Thsu here I would normally expect a phase to look like:

```
  buildPhase = ''
    runHook preBuild # added

    make csrc
    cd csrc
    # Using -std=gnu89 to prevent errors that occur with default args
    make CC='gcc -std=gnu89 -w -Wno-error=int-conversion'

    runHook postBuild # added here
```
