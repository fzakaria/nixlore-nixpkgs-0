From: "Kharacternyk" <Kharacternyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Tue, 31 Mar 2026 18:17:14 +0000
Message-ID: <493089.rc3017546424@nixpkgs.nixlore.dev>
In-Reply-To: <493089.rc3012564427@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev> <493089.rc3012564427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#discussion_r3017546424
X-GitHub-Login: Kharacternyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/synchronicity/default.nix b/pkgs/development/python-modules/synchronicity/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  };
> +
> +  build-system = [ hatchling ];
> +  dependencies = [ typing-extensions ];
> +  optional-dependencies.compile = [ sigtools ];
> +
> +  nativeCheckInputs = [
> +    gevent

Right, thanks, added a guard. I wasn't sure if I should just remove it since unstable ships with 3.13 and 3.14 or add a guard for people that might keep custom expressions for 3.12, decided to add a guard
