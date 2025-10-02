From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdktf-cli: migrate from nodePackages
Date: Thu, 02 Oct 2025 17:29:23 +0000
Message-ID: <448030.rc2399561001@nixpkgs.nixlore.dev>
In-Reply-To: <448030.patch.445d18171f87@nixpkgs.nixlore.dev>
References: <448030@nixpkgs.nixlore.dev> <448030.patch.445d18171f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448030#discussion_r2399561001
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdktf-cli/package.nix b/pkgs/by-name/cd/cdktf-cli/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +    runHook preInstall
> +
> +    yarn --offline --production install
> +
> +    mkdir -p "$out/lib/node_modules/cdktf-cli"
> +    cp -rL node_modules packages/cdktf-cli/bundle packages/cdktf-cli/package.json "$out/lib/node_modules/cdktf-cli/"
> +
> +    makeWrapper "${nodejs}/bin/node" "$out/bin/cdktf" \

```suggestion
    makeWrapper "${lib.getExe nodejs}" "$out/bin/cdktf" \
```
