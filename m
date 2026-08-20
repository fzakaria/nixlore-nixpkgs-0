From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maia3: init at 0.1.0-unstable-2026-05-25
Date: Thu, 20 Aug 2026 00:20:47 +0000
Message-ID: <545823.rc3817722850@nixpkgs.nixlore.dev>
In-Reply-To: <545823.rc3797048801@nixpkgs.nixlore.dev>
References: <545823@nixpkgs.nixlore.dev> <545823.rc3797048801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545823#discussion_r3817722850
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/maia3/default.nix b/pkgs/development/python-modules/maia3/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    rev = "1e13597c42d4858b7cfd7cfdae01e297263364b2";
> +    hash = "sha256-gDgZTetHVB+KVKNJvAdcgjfvUBNwvWbDra1D8gQDvw8=";
> +  };
> +
> +  __structuredAttrs = true;
> +
> +  pythonRemoveDeps = [
> +    "python-chess" # named "chess" in nixpkgs

Just did 

```nix
  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail '"python-chess"' '"chess"'
  '';
```

In the latest amending
