From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfuzz: init at 0.7.0-unstable
Date: Wed, 08 Oct 2025 20:38:26 +0000
Message-ID: <450058.rc2414982726@nixpkgs.nixlore.dev>
In-Reply-To: <450058.patch.28f3a1081b95@nixpkgs.nixlore.dev>
References: <450058@nixpkgs.nixlore.dev> <450058.patch.28f3a1081b95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450058#discussion_r2414982726
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sf/sfuzz/package.nix b/pkgs/by-name/sf/sfuzz/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +  preVersionCheck = ''
> +    export version=$(echo '${finalAttrs.version}' | cut -d- -f1)
> +  '';
> +
> +  meta = with lib; {

remove with lib;
