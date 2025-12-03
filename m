From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acli: init at 1.3.7
Date: Wed, 03 Dec 2025 15:51:33 +0000
Message-ID: <446714.rc2585667894@nixpkgs.nixlore.dev>
In-Reply-To: <446714.patch.ebf0c14e73ac@nixpkgs.nixlore.dev>
References: <446714@nixpkgs.nixlore.dev> <446714.patch.ebf0c14e73ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446714#discussion_r2585667894
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acli/update.py b/pkgs/by-name/ac/acli/update.py
> @@ -0,0 +1,90 @@
> [...]
> +    elif "darwin_arm64" in url:
> +        return "aarch64-darwin"
> +    elif "linux_amd64" in url:
> +        return "x86_64-linux"
> +    elif "linux_arm64" in url:
> +        return "aarch64-linux"
> +    else:
> +        raise Exception(f"Unknown architecture: ${url}")

The error message uses shell-style variable interpolation (`${url}`) instead of Python f-string syntax. This should be `{url}` without the dollar sign.
```suggestion
        raise Exception(f"Unknown architecture: {url}")
```
