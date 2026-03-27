From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mauiman, mauikit: init at 4.0.2
Date: Fri, 27 Mar 2026 09:50:37 +0000
Message-ID: <503209.rc3000016833@nixpkgs.nixlore.dev>
In-Reply-To: <503209.patch.d0734f100aca@nixpkgs.nixlore.dev>
References: <503209@nixpkgs.nixlore.dev> <503209.patch.d0734f100aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503209#discussion_r3000016833
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mauiman/package.nix b/pkgs/by-name/ma/mauiman/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "mauiman";
> +  version = "4.0.2";
> +
> +  src = fetchFromGitLab {
> +    domain = "invent.kde.org";
> +    owner = "maui";
> +    repo = "mauiman";
> +    rev = "v${version}";

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "mauiman";
  version = "4.0.2";

  src = fetchFromGitLab {
    domain = "invent.kde.org";
    owner = "maui";
    repo = "mauiman";
    tag = "v${finalAttrs.version}";
```
