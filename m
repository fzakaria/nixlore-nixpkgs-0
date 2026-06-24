From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ory-talos: init at 26.2.0
Date: Wed, 24 Jun 2026 20:06:57 +0000
Message-ID: <534800.rc3469941109@nixpkgs.nixlore.dev>
In-Reply-To: <534800.rc3464901559@nixpkgs.nixlore.dev>
References: <534800@nixpkgs.nixlore.dev> <534800.rc3464901559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534800#discussion_r3469941109
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/ory-talos/package.nix b/pkgs/by-name/or/ory-talos/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-GmtBCV143IW3jACOC0S+pMYPWKcGZ3PFy29JtOEfGPo=";
> +    leaveDotGit = true;
> +    postFetch = ''
> +      cd $out
> +      date -u -d "@$(git log -1 --pretty=%ct)" "+%Y-%m-%d_%H:%M:%S" > $out/SOURCE_DATE
> +      find "$out" -name .git -print0 | xargs -0 rm -rf
> +    '';

i just removed it entirely
