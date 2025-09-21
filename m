From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.makeAlias: init with by-name support
Date: Sun, 21 Sep 2025 15:49:58 +0000
Message-ID: <442066.rc2366285764@nixpkgs.nixlore.dev>
In-Reply-To: <442066.rc2366271467@nixpkgs.nixlore.dev>
References: <442066@nixpkgs.nixlore.dev> <442066.rc2366271467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442066#discussion_r2366285764
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -365,6 +378,35 @@ rec {
> [...]
> +    self: name:
> +    {
> +      type,
> +      package ? null,
> +      reason ? null,
> +      release ? null,
> +    }:
> +    assert type == "alias";

Well, that's the part that we need to keep the typing a bit stronger than freeform. If we ever want to extend this to other things like scopes or so, we better have `type` here, so we're not "an attrset means alias" deadend.
