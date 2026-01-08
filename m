From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: improve switch inhibitors
Date: Thu, 08 Jan 2026 18:48:07 +0000
Message-ID: <477800.rc2673485612@nixpkgs.nixlore.dev>
In-Reply-To: <477800.patch.3408d1a4a96e@nixpkgs.nixlore.dev>
References: <477800@nixpkgs.nixlore.dev> <477800.patch.3408d1a4a96e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477800#discussion_r2673485612
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switchable-system.nix b/nixos/modules/system/activation/switchable-system.nix
> @@ -67,80 +67,86 @@
> [...]
> +              map(
> +                select(.key | in ($new)) |
> +                select(.value != $new.[.key]) |
> +                [ .key, ":", .value, "->", $new.[.key] ] | join(" ")
> +              ) |
> +              join("\n")
> +            ' \
> +          )"

Is this going to break when `$current_inhibitors` is a list of store paths using the old option type?
