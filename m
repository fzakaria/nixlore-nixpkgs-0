From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapi-generator-cli: 7.18.0 -> 7.21.0
Date: Sat, 07 Feb 2026 04:06:34 +0000
Message-ID: <483728.rc2776970210@nixpkgs.nixlore.dev>
In-Reply-To: <483728.rc2758827048@nixpkgs.nixlore.dev>
References: <483728@nixpkgs.nixlore.dev> <483728.rc2758827048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483728#discussion_r2776970210
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openapi-generator-cli/package.nix b/pkgs/by-name/op/openapi-generator-cli/package.nix
> @@ -21,10 +21,10 @@ let
> [...]
>        repo = "openapi-generator";
>        tag = "v${version}";
> -      hash = "sha256-D7F4fbgXqUMH0ZOsnGtB3gVWmans0MPdD7ix6ImXsfA=";
> +      hash = "sha256-16fkBz2TndueBzYq0pLxhxFxxZfF9WsmxQjKzeiqZcU=";
>      };
>  
> -    mvnHash = "sha256-17siKb+TIYAuY1p7+1mcc3QY+Rfnsoy+CJiWT5LFM0w=";
> +    mvnHash = "sha256-jECb8CTszK66ummdBhgngtuXDtXAT8qygz+k8uhwVyQ=";

Ah actually there's an easier explanation: I think I used the wrong (old) maven deps output:

```
$ find /nix/store -maxdepth 1 -type d -print0 |
  xargs -0 -n 200 nix path-info --json |
  jq -r '
    .[]
    | select(.narHash=="sha256-jECb8CTszK66ummdBhgngtuXDtXAT8qygz+k8uhwVyQ=")
    | .path
  '
[...]
/nix/store/fdmcd11pgwmpns5c1s0jscw5lpdymrxn-maven-deps-openapi-generator-cli-7.18.0
[...]
```
