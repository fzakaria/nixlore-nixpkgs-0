From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sanic: disable failing test on darwin
Date: Sat, 24 Jan 2026 21:23:23 +0000
Message-ID: <479175.rc2724622174@nixpkgs.nixlore.dev>
In-Reply-To: <479175.rc2723521010@nixpkgs.nixlore.dev>
References: <479175@nixpkgs.nixlore.dev> <479175.rc2723521010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479175#discussion_r2724622174
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
> @@ -101,6 +101,8 @@ buildPythonPackage rec {
>      "test_create_server_trigger_events"
>      "test_multiple_uvloop_configs_display_warning"
>      "test_uvloop_cannot_never_called_with_create_server"
> +    # AssertionError: assert 'text/xml; charset=utf-8' == 'application/xml'
> +    "test_guess_content_type"

Thanks, that helps a lot!

I forgot to mention that sanic-ext only fails to build without msgspec 0.20.0 on Python 3.14.

That msgspec bump is in `python-updates` now btw.
