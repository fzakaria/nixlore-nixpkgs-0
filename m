From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaffer: init at 1.6.21.1
Date: Wed, 29 Jul 2026 20:03:58 +0000
Message-ID: <547180.rc3677691551@nixpkgs.nixlore.dev>
In-Reply-To: <547180.patch.131993664029@nixpkgs.nixlore.dev>
References: <547180@nixpkgs.nixlore.dev> <547180.patch.131993664029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547180#discussion_r3677691551
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gaffer/package.nix b/pkgs/by-name/ga/gaffer/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    cp -r * $out/.
> +
> +    if [ ! ${toString(withArnold)} ]; then
> +      rm -r $out/arnold
> +    fi
> +    if [ ! ${toString(withRenderman)} ]; then
> +      rm -r $out/renderMan
> +    fi

```suggestion
    ${lib.optionalString (!withArnold) "rm -r $out/arnold"}
    ${lib.optionalString (!withRenderman) "rm -r $out/renderMan"}
```
