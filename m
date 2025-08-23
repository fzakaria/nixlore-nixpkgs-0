From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: init at 0-unstable-2025-01-06
Date: Sat, 23 Aug 2025 21:50:05 +0000
Message-ID: <428206.rc2296338392@nixpkgs.nixlore.dev>
In-Reply-To: <428206@nixpkgs.nixlore.dev>
References: <428206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428206#discussion_r2296338392
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphite-editor/package.nix b/pkgs/by-name/gr/graphite-editor/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +
> +      # libcef uses finalAttrs.version while fetching src therefore we don't need to override src
> +      __intentionallyOverridingVersion = true;
> +
> +      # strip debug symbols to reduce size
> +      postInstall = ''
> +        strip $out/lib/*
> +      '';

I think this could also be done by setting `dontStrip` back to `false` here?
