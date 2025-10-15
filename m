From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fireminipro: init at v0.0.7
Date: Wed, 15 Oct 2025 20:44:47 +0000
Message-ID: <452097.rc2433895123@nixpkgs.nixlore.dev>
In-Reply-To: <452097.rc2431251733@nixpkgs.nixlore.dev>
References: <452097@nixpkgs.nixlore.dev> <452097.rc2431251733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452097#discussion_r2433895123
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fireminipro/package.nix b/pkgs/by-name/fi/fireminipro/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "Jartza";
> +    repo = "fireminipro";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-+flVdPInMBnQgQyqXkbvrMcth0/4yII36xdjSnfe+wE=";
> +  };
> +

FWIW, `strictDeps = true;` is almost aways preferred IMO.  This is not a style choice, but rather making sure we don't shoot ourselves in the foot.  There's `nativeBuildInputs` and `buildInputs`, they are different, therefore separate.  Many builders already does that by default, for example, `buildRustPackage`.
