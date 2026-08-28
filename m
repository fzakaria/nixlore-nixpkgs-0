From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-sitemap: init at 0.1.2
Date: Fri, 28 Aug 2026 09:03:19 +0000
Message-ID: <556802.rc3879324751@nixpkgs.nixlore.dev>
In-Reply-To: <556802.patch.c0a08176fd29@nixpkgs.nixlore.dev>
References: <556802@nixpkgs.nixlore.dev> <556802.patch.c0a08176fd29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556802#discussion_r3879324751
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-sitemap/package.nix b/pkgs/by-name/md/mdbook-sitemap/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-7Rlrrnya8axhM4r9NxyONXkVL2lQde1BCfR3o+SIz/k=";
> +
> +  nativeCheckInputs = [ mdbook ];
> +  preCheck = ''
> +    PATH+=":$(echo "$PWD"/target/*/release)"
> +  '';

A comment as to why would be nice as well, sorry for not telling you earlier:

```suggestion
  nativeCheckInputs = [ mdbook ];
  
  # Tests try to execute the binary
  preCheck = ''
    PATH+=":$(echo "$PWD"/target/*/release)"
  '';
```
