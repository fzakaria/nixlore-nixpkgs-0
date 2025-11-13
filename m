From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysrepo: init at 3.7.11
Date: Thu, 13 Nov 2025 21:54:46 +0000
Message-ID: <460480.rc2525057761@nixpkgs.nixlore.dev>
In-Reply-To: <460480.patch.5852f3406a30@nixpkgs.nixlore.dev>
References: <460480@nixpkgs.nixlore.dev> <460480.patch.5852f3406a30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460480#discussion_r2525057761
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysrepo/package.nix b/pkgs/by-name/sy/sysrepo/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ]
> +  ++ lib.optional (!enableExamples) "-DENABLE_EXAMPLES=OFF";
> +
> +  passthru.updateScript = gitUpdater {
> +    rev-prefix = "v";
> +  };
> +
> +  meta = with lib; {

remove with lib; as it increases eval times
