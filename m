From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nanobot: init at 0.4.2
Date: Tue, 07 Jul 2026 13:43:34 +0000
Message-ID: <538524.rc3536929233@nixpkgs.nixlore.dev>
In-Reply-To: <538524.rc3535255799@nixpkgs.nixlore.dev>
References: <538524@nixpkgs.nixlore.dev> <538524.rc3535255799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538524#discussion_r3536929233
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanobot/package.nix b/pkgs/by-name/na/nanobot/package.nix
> @@ -0,0 +1,174 @@
> [...]
> +
> +  pythonRelaxDeps = true;
> +
> +  dependencies =
> +    with python3Packages;
> +    [
> +      anthropic
> +      boto3

`boto3` is a main dependency in upstream `pyproject.toml` (`boto3>=1.43.0` under `[project] dependencies`), so it is correctly in `dependencies`, not `optional-dependencies`.
