From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] lib.modules: further performance cleanups
Date: Sun, 08 Nov 2026 05:58:06 +0000
Message-ID: <583396.rc4505227426@nixpkgs.nixlore.dev>
In-Reply-To: <583396.patch.e9b9dd80ec09@nixpkgs.nixlore.dev>
References: <583396@nixpkgs.nixlore.dev> <583396.patch.e9b9dd80ec09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583396#discussion_r4505227426
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1319,17 +1319,17 @@ let
> [...]
> -              value:
> -              if value._type or null == "definition" then
> -                value
> +              v:
> +              if v._type or null == "definition" then
> +                v
>                else
>                  {

Maybe we should bind `@ def`, and then do `else def`.
