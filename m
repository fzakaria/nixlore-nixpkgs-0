From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 2.20.15 -> 3.0.4
Date: Thu, 23 Jul 2026 18:14:22 +0000
Message-ID: <544859.rc3640367672@nixpkgs.nixlore.dev>
In-Reply-To: <544859.rc3639821881@nixpkgs.nixlore.dev>
References: <544859@nixpkgs.nixlore.dev> <544859.rc3639821881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544859#discussion_r3640367672
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
> @@ -68,29 +56,32 @@ let
> [...]
> -      url = "https://github.com/paperless-ngx/paperless-ngx/commit/5e1202a4168fbc8e36f816f36eb16dd7636e9d9c.diff";
> -      includes = [ "src/*" ];
> -      hash = "sha256-ZDC+T4DyOBBV8SCw8xyeYGua1XOhiP7eoZthnSE/Fkk=";
> -    })
> -  ];
> -
>    postPatch = ''
>      # pytest-xdist with to many threads makes the tests flaky

It's a flakiness issue so hard to know for sure, but I think it should be fine without now? Brief glance over their testing stuff, they have some mitigation for flakiness in place for a while now (sometime during v2 I think: `--dist=loadscope` & using `pytest-rerunfailures`)

With a sample count of 2 (massive I know), both pass without the 3 worker downgrade, dropped it
