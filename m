From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mauiman, mauikit: init at 4.0.2
Date: Fri, 27 Mar 2026 09:49:57 +0000
Message-ID: <503209.rc3000013750@nixpkgs.nixlore.dev>
In-Reply-To: <503209.patch.d0734f100aca@nixpkgs.nixlore.dev>
References: <503209@nixpkgs.nixlore.dev> <503209.patch.d0734f100aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503209#discussion_r3000013750
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mauikit/package.nix b/pkgs/by-name/ma/mauikit/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pname = "mauikit";
> +  version = "4.0.2";
> +
> +  src = fetchFromGitLab {
> +    domain = "invent.kde.org";
> +    owner = "maui";
> +    repo = "mauikit";
> +    rev = "v${version}";

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "mauikit";
  version = "4.0.2";

  src = fetchFromGitLab {
    domain = "invent.kde.org";
    owner = "maui";
    repo = "mauikit";
    tag = "v${finalAttrs.version}";
```
