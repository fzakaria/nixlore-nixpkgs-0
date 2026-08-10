From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n2-as-ninja: init
Date: Mon, 10 Aug 2026 22:12:49 +0000
Message-ID: <448640.rc3753796241@nixpkgs.nixlore.dev>
In-Reply-To: <448640.patch.a9255da9404e@nixpkgs.nixlore.dev>
References: <448640@nixpkgs.nixlore.dev> <448640.patch.a9255da9404e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448640#discussion_r3753796241
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n2/n2-as-ninja/package.nix b/pkgs/by-name/n2/n2-as-ninja/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +runCommand "${pname}-${version}"
> +  {
> +    inherit pname version;
> +
> +    passthru.unwrapped = n2;
> +
> +    meta = n2.meta // {
> +      inherit mainProgram;

This will break position, I would recommend to take all the attributes you need.
