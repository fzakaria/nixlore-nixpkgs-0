From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fabric-servers: init at 1.14-1.21.7
Date: Tue, 15 Jul 2025 07:36:42 +0000
Message-ID: <425221.rc2206674560@nixpkgs.nixlore.dev>
In-Reply-To: <425221.rc2206501022@nixpkgs.nixlore.dev>
References: <425221@nixpkgs.nixlore.dev> <425221.rc2206501022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425221#discussion_r2206674560
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fabric-servers/derivation.nix b/pkgs/games/fabric-servers/derivation.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +    inherit (final) url hash;
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  dontUnpack = true;
> +  dontBuild = true;

Yup, just remove the `dontBuild` line, it's not necessary (exactly because of the reasons you described: there's nothing to do, and the phase will be skipped anyway)
