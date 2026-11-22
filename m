From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbowarp-desktop: init at 1.17.1
Date: Sun, 22 Nov 2026 03:17:12 +0000
Message-ID: <590741.rc4656396417@nixpkgs.nixlore.dev>
In-Reply-To: <590741.patch.04b21318f97e@nixpkgs.nixlore.dev>
References: <590741@nixpkgs.nixlore.dev> <590741.patch.04b21318f97e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590741#discussion_r4656396417
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turbowarp-desktop/package.nix b/pkgs/by-name/tu/turbowarp-desktop/package.nix
> @@ -0,0 +1,204 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "TurboWarp";
> +    repo = "desktop";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-GlskCKs3ywxYaajdYKUrTUHAG4yUJrj5/5Rvz+cEJSQ=";
> +  };
> +  # Changes Exec= in the .desktop file to point to the wrapper in PATH
> +  patches = [ ./desktop.patch ];

I would just use `subsituteInPlace` for this instead since it's a one line trivial change.
