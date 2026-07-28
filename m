From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{natto-py,openepub,subtitle-parser}: init; lute3: init at 3.10.1
Date: Tue, 28 Jul 2026 19:16:36 +0000
Message-ID: <504804.rc3668510408@nixpkgs.nixlore.dev>
In-Reply-To: <504804.rc3007297082@nixpkgs.nixlore.dev>
References: <504804@nixpkgs.nixlore.dev> <504804.rc3007297082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504804#discussion_r3668510408
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lute3/package.nix b/pkgs/by-name/lu/lute3/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +            repo = "platformdirs";
> +            tag = version;
> +            hash = "sha256-E3qwAczUzJOYO4IDul9uO6K6wowOtYpQ7Q76TA+lIho=";
> +          };
> +        }
> +      );
> +
> +      waitress = before.waitress.overridePythonAttrs (

Same as platformdirs — `waitress_2` doesn't exist in master. lute3's only use is `from waitress import serve`, unchanged in 3.x, so the pin is relaxed via `pythonRelaxDeps` rather than vendoring waitress 2.1.2. Builds and tests green against waitress 3.0.2.
