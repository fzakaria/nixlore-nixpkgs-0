From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mycli: 1.44.2 -> 2.20.0
Date: Sat, 19 Sep 2026 14:31:03 +0000
Message-ID: <522107.rc4053448629@nixpkgs.nixlore.dev>
In-Reply-To: <522107.patch.80398a84a276@nixpkgs.nixlore.dev>
References: <522107@nixpkgs.nixlore.dev> <522107.patch.80398a84a276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522107#discussion_r4053448629
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clickdc/default.nix b/pkgs/development/python-modules/clickdc/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  };
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  postPatch = ''
> +        substituteInPlace pyproject.toml \

This is gross. I see we do it throughout nixpkgs, though.

I also see we asked setuptools-git-versioning for help here: https://github.com/dolfinus/setuptools-git-versioning/issues/77. Is it applicable? Or would it require asking clickdc to change to using a file for versioning?
