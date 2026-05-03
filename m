From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mystmd: 1.3.18 -> 1.8.3
Date: Sun, 03 May 2026 13:52:30 +0000
Message-ID: <511992.rc3178206966@nixpkgs.nixlore.dev>
In-Reply-To: <511992.patch.29bd4475ae60@nixpkgs.nixlore.dev>
References: <511992@nixpkgs.nixlore.dev> <511992.patch.29bd4475ae60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511992#discussion_r3178206966
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mystmd/package.nix b/pkgs/by-name/my/mystmd/package.nix
> @@ -1,30 +1,98 @@
> [...]
> +  inherit pname version;
> +
> +  strictDeps = true;
>  
>    src = fetchFromGitHub {
>      owner = "jupyter-book";
>      repo = "mystmd";
>      rev = "mystmd@${version}";

Optional, but this removes ambiguity between branches and tags. (`src.rev` will still work for the changelog even if you apply this change.)

```suggestion
    tag = "mystmd@${version}";
```
