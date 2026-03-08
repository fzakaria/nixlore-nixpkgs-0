From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glitchtip: 5.2.1 -> 6.0.9 -> 6.1.4
Date: Sun, 08 Mar 2026 00:16:00 +0000
Message-ID: <497264.rc2900864975@nixpkgs.nixlore.dev>
In-Reply-To: <497264.patch.c17f09a1ce38@nixpkgs.nixlore.dev>
References: <497264@nixpkgs.nixlore.dev> <497264.patch.c17f09a1ce38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497264#discussion_r2900864975
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-vtasks/default.nix b/pkgs/development/python-modules/django-vtasks/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +      --replace-fail "async def test_async_stale_connection():" "@pytest.mark.asyncio
> +    async def test_async_stale_connection():"
> +  '';
> +
> +  build-system = [ hatchling ];
> +
> +  dependencies = [
> +    django_6

Pass the normal django and mark the package broken on older python versions.

Then use packageOverrides to unbreak it in your applciation.
