From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arashi: init at unstable-2025-08-14
Date: Thu, 14 Aug 2025 19:03:58 +0000
Message-ID: <433675.rc2277496169@nixpkgs.nixlore.dev>
In-Reply-To: <433675.patch.ce3fd0217d10@nixpkgs.nixlore.dev>
References: <433675@nixpkgs.nixlore.dev> <433675.patch.ce3fd0217d10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433675#discussion_r2277496169
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/arashi-icon-theme/default.nix b/pkgs/data/icons/arashi-icon-theme/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "arashi-icon-theme";
> +  version = "unstable-2025-08-14";
> +
> +  src = fetchFromGitHub {
> +    owner = "0hStormy";
> +    repo = "Arashi";
> +    rev = "main";

You can't put down a moving target like this, the next time somebody commits to that branch, the hash will not match anymore. Please use the exact commit hash, if you're targeting an unstable version.

However in this case, the repo has tags and versions, so you should use:

```suggestion
    tag = version;
```
