From: "p0lyw0lf" <p0lyw0lf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sanic: disable failing test on darwin
Date: Sat, 24 Jan 2026 03:11:04 +0000
Message-ID: <479175.rc2723521010@nixpkgs.nixlore.dev>
In-Reply-To: <479175.patch.3541a58a5672@nixpkgs.nixlore.dev>
References: <479175@nixpkgs.nixlore.dev> <479175.patch.3541a58a5672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479175#discussion_r2723521010
X-GitHub-Login: p0lyw0lf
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

Skipping the following test fixes `nix-build -A python3Packages.sanic` on x86_64-darwin and aarch64-darwin for me:

```suggestion
    # AssertionError: assert 'text/xml; charset=utf-8' == 'application/xml'
    "test_guess_content_type"
    # KeyError: "getgrnam(): name not found: 'root'"
    "test_validate_group_sets_gid"
```

I will note that, even without the other msgspec PR, sanic-ext also builds/tests with this change on my machines.

(sorry for the delayed review btw)
