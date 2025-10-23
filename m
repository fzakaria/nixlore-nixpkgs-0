From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Thu, 23 Oct 2025 19:41:50 +0000
Message-ID: <440052.rc2456987605@nixpkgs.nixlore.dev>
In-Reply-To: <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2456987605
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concourse/resource-types.nix b/pkgs/by-name/co/concourse/resource-types.nix
> @@ -0,0 +1,40 @@
> [...]
> +          hash = "sha256-x03ALo0wA6jiUtdkktLsnUZIUk1VBJGkhUMLXhvNnlY=";
> +        };
> +        aarch64-darwin = {
> +          url = "https://github.com/concourse/concourse/releases/download/v${version}/concourse-${version}-darwin-arm64.tgz";
> +          hash = "sha256-IxhgePX9nqVhR24kkVtWECpyiR3UBMJLWNiAzAN4xnU=";
> +        };
> +      }
> +      .${stdenv.hostPlatform.system};

```suggestion
      .${stdenv.hostPlatform.system} or throw "concourse resource-types unsupported system ${stdenv.hostPlatform.system}";
```
