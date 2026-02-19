From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ansible-language-server: init at 1.2.4
Date: Thu, 19 Feb 2026 17:18:47 +0000
Message-ID: <491443.rc2829109931@nixpkgs.nixlore.dev>
In-Reply-To: <491443.patch.42d38666ca8e@nixpkgs.nixlore.dev>
References: <491443@nixpkgs.nixlore.dev> <491443.patch.42d38666ca8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491443#discussion_r2829109931
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/ansible-language-server/default.nix b/pkgs/development/tools/language-servers/ansible-language-server/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    owner = "ansible";
> +    repo = "vscode-ansible";
> +    tag = "v${version}";
> +    hash = "sha256-DsEW3xP8Fa9nwPuyEFVqG6rvAZgr4TDB6jhyixdvqt8=";
> +  };
> +
> +  # Fixed-output derivation to fetch yarn berry dependencies
> +  offlineCache = pkgs.stdenvNoCC.mkDerivation {

This should not be using its own derivation, but the dependencies fetcher we already have in nixpkgs. See https://nixos.org/manual/nixpkgs/stable/#javascript-yarn-v3-v4, which should also remove the need for doing manual cache setup via `yarnBerryConfigHook`.
