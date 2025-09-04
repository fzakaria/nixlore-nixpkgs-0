From: "MDM23" <MDM23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surrealist: 3.2.4 -> 3.6.1
Date: Thu, 04 Sep 2025 08:02:35 +0000
Message-ID: <439262.rc2321200510@nixpkgs.nixlore.dev>
In-Reply-To: <439262.patch.51d4e80ba38e@nixpkgs.nixlore.dev>
References: <439262@nixpkgs.nixlore.dev> <439262.patch.51d4e80ba38e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439262#discussion_r2321200510
X-GitHub-Login: MDM23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
> @@ -46,31 +46,52 @@ let
> [...]
> +  node_modules = stdenv.mkDerivation {
> +    inherit (finalAttrs) src version;
> +    pname = "surrealist-node_modules";
> +    impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
> +      "GIT_PROXY_COMMAND"
> +      "SOCKS_SERVER"
> +    ];
> +    nativeBuildInputs = [ bun ];

```suggestion
    nativeBuildInputs = [
        bun
        writableTmpDirAsHomeHook
    ];
```
