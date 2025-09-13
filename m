From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orbstack: init at 2.0.3-19876
Date: Sat, 13 Sep 2025 16:23:13 +0000
Message-ID: <441982.rc2346818051@nixpkgs.nixlore.dev>
In-Reply-To: <441982.rc2346639950@nixpkgs.nixlore.dev>
References: <441982@nixpkgs.nixlore.dev> <441982.rc2346639950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441982#discussion_r2346818051
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orbstack/package.nix b/pkgs/by-name/or/orbstack/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    }
> +  ) sourceData;
> +in
> +stdenvNoCC.mkDerivation {
> +  pname = "orbstack";
> +  inherit version;
> +
> +  src = sources.${system} or (throw "unsupported system ${system}");

Thank you. I think you meant `finalAttrs.passthru.sources` (since that's what I found elsewhere in the tree, and it didn't work without `passthru`), so I've changed it to that.
