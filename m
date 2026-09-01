From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Tue, 01 Sep 2026 18:48:31 +0000
Message-ID: <552984.rc3907298705@nixpkgs.nixlore.dev>
In-Reply-To: <552984.patch.396c1a93ab05@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.patch.396c1a93ab05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3907298705
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "lklynet";
> +    repo = "aurral";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-Ceo5CHIGa+98XFLazqmAyAV64rzDYqB0gvJ95AKwfUk=";
> +  };
> +
> +  patches = [

Here it is usual to have a comment to explain why the patch is needed. Eg.

```nix
# Upstream does not include the backend, frontend, and lib directories
# in the npm package, so explicitly include the runtime files.
patches = [ ./package.json.patch ];
```
