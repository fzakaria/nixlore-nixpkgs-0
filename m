From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.pyrate-limiter_2: init at 2.10.0
Date: Mon, 09 Feb 2026 10:09:53 +0000
Message-ID: <488243.rc2781749269@nixpkgs.nixlore.dev>
In-Reply-To: <488243.rc2779762287@nixpkgs.nixlore.dev>
References: <488243@nixpkgs.nixlore.dev> <488243.rc2779762287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488243#discussion_r2781749269
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrate-limiter_2/default.nix b/pkgs/development/python-modules/pyrate-limiter_2/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  nativeBuildInputs = [ poetry-core ];
> +
> +  pythonImportsCheck = [ "pyrate_limiter" ];
> +
> +  # The only consumer of this is Lutris (via python-moddb), and it requires 2.x,
> +  # so don't auto-update it and break Lutris every python-updates.
> +  # FIXME: remove when python-moddb updates.
> +  passthru.skipBulkUpdate = true;

> What about @r-ryantm?

You mean that the comment should mention `@r-ryantm` too? I agree, but this whole comment is incorrect (it was copy-pasted from a different expression). I think it is clear from the fact that this is a pinned version (the fact the attribute is suffixed with `_2`), that this attribute should not be updated in these bulk updates. I hope that `@r-ryantm` will read this `passthru` attribute too.
