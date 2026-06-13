From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charles: 5.2.1 -> 5.2.2, support darwin
Date: Sat, 13 Jun 2026 06:22:24 +0000
Message-ID: <531249.rc3407537974@nixpkgs.nixlore.dev>
In-Reply-To: <531249.patch.de3bb86e35ae@nixpkgs.nixlore.dev>
References: <531249@nixpkgs.nixlore.dev> <531249.patch.de3bb86e35ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531249#discussion_r3407537974
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
> @@ -14,13 +15,17 @@ let
> [...]
> +      mainProgram ? "charles",
>        ...
> -    }@attrs:
> +    }:
>      let
> +      srcData =
> +        sources.${stdenv.hostPlatform.system}
> +          or (throw "Unsupported system: ${stdenv.hostPlatform.system} for Charles ${version}");

The thrown error doesn’t tell users which systems are supported. Consider including the supported values from `sources` (e.g., `builtins.attrNames sources`) in the message so it’s actionable when evaluation fails.
