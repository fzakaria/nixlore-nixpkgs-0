From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egctl: init at 1.5.1
Date: Sat, 26 Jul 2025 18:03:53 +0000
Message-ID: <428636.rc2233126866@nixpkgs.nixlore.dev>
In-Reply-To: <428636.rc2233098742@nixpkgs.nixlore.dev>
References: <428636@nixpkgs.nixlore.dev> <428636.rc2233098742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428636#discussion_r2233126866
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eg/egctl/package.nix b/pkgs/by-name/eg/egctl/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  passthru.tests = {
> +    version = testers.testVersion {
> +      package = egctl;
> +      command = "egctl version --remote=false";
> +      version = "v${finalAttrs.version}";
> +    };
> +  };

The hook doesn't do any splitting, it is one argument:

```
Error: unknown command "version --remote=false" for "egctl"
```
