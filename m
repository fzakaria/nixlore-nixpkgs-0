From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: init at 18.1.17
Date: Thu, 10 Sep 2026 14:58:21 +0000
Message-ID: <552262.rc3980429227@nixpkgs.nixlore.dev>
In-Reply-To: <552262.rc3980218207@nixpkgs.nixlore.dev>
References: <552262@nixpkgs.nixlore.dev> <552262.rc3980218207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552262#discussion_r3980429227
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
> @@ -0,0 +1,249 @@
> [...]
> +    find $out/lib/omp/node_modules -type f -name '*.exe' -delete
> +
> +    makeWrapper "${lib.getExe bun}" "$out/bin/omp" \
> +      --add-flags "$out/lib/omp/packages/coding-agent/dist/cli.js" \
> +      ${lib.optionalString withPuppeteer ''
> +        --set PUPPETEER_SKIP_CHROMIUM_DOWNLOAD true \
> +        --set PUPPETEER_EXECUTABLE_PATH "${lib.getExe chromium}"
> +      ''}

It's for convenience, but if we want to nuke it, we can

```suggestion
```

(along with the input)
