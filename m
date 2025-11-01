From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] web-apps: init at 2.0.1
Date: Sat, 01 Nov 2025 13:56:14 +0000
Message-ID: <457517.rc2483734226@nixpkgs.nixlore.dev>
In-Reply-To: <457517.patch.295d5731b093@nixpkgs.nixlore.dev>
References: <457517@nixpkgs.nixlore.dev> <457517.patch.295d5731b093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457517#discussion_r2483734226
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/web-apps/package.nix b/pkgs/by-name/we/web-apps/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = " Web applications at your fingertips.";
> +    homepage = "https://github.com/cosmic-utils/web-apps";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ berrij ];
> +  };

`meta.platforms` must be set:
1. with it, you can limit on what platforms the package will be evaluated
2. without it, Hydra won't build the package (and this one's too heavy to let everyone compile locally)

Since this is a Cosmic project (and thus using Wayland), it must be limited to
```suggestion
    platforms = lib.platforms.linux;
  };
```
