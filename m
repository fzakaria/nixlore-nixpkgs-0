From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] indigo: init at 0.1.10
Date: Fri, 27 Mar 2026 08:35:24 +0000
Message-ID: <503946.rc2999673969@nixpkgs.nixlore.dev>
In-Reply-To: <503946.patch.3363021930c4@nixpkgs.nixlore.dev>
References: <503946@nixpkgs.nixlore.dev> <503946.patch.3363021930c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503946#discussion_r2999673969
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/indigo/package.nix b/pkgs/by-name/in/indigo/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +buildGoModule rec {
> +  pname = "indigo";
> +  version = "0.1.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "bluesky-social";
> +    repo = "indigo";
> +    rev = "tap-v${version}";

```suggestion
buildGoModule (finalAttrs: {
  pname = "indigo";
  version = "0.1.10";

  src = fetchFromGitHub {
    owner = "bluesky-social";
    repo = "indigo";
    rev = "tap-v${finalAttrs.version}";
```
