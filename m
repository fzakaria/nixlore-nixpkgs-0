From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] affinity: init at 3.0.1
Date: Sat, 29 Nov 2025 14:33:14 +0000
Message-ID: <465881.rc2573041655@nixpkgs.nixlore.dev>
In-Reply-To: <465881.patch.83651dd351bf@nixpkgs.nixlore.dev>
References: <465881@nixpkgs.nixlore.dev> <465881.patch.83651dd351bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465881#discussion_r2573041655
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/affinity/package.nix b/pkgs/by-name/af/affinity/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +      hash = "sha256-Ew3fukQWwKOrl/l7dPy6ZWj9sN592V1l+qep0zvQRIk=";
> +    };
> +
> +    aarch64-darwin = fetchurl {
> +      url  = "https://downloads.affinity.studio/Affinity.dmg";
> +      hash = "sha256-Ew3fukQWwKOrl/l7dPy6ZWj9sN592V1l+qep0zvQRIk=";
> +    };
> +  };

Am I missing something? those two downloads are the same, no?

While I would prefer not using `rec` here, I would really like making it clear to the reader that the two platforms are actually the same. Example:


```suggestion
  sources = rec {
    x86_64-darwin = fetchurl {
      url  = "https://downloads.affinity.studio/Affinity.dmg";
      hash = "sha256-Ew3fukQWwKOrl/l7dPy6ZWj9sN592V1l+qep0zvQRIk=";
    };

    aarch64-darwin = x86_64-darwin;
  };
```
