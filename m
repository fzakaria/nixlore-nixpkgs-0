From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.robotframework: 7.4.2 -> 7.5.1
Date: Thu, 12 Nov 2026 17:55:59 +0000
Message-ID: <586468.rc4554258507@nixpkgs.nixlore.dev>
In-Reply-To: <586468.rc4534528865@nixpkgs.nixlore.dev>
References: <586468@nixpkgs.nixlore.dev> <586468.rc4534528865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586468#discussion_r4554258507
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework/default.nix b/pkgs/development/python-modules/robotframework/default.nix
> @@ -1,37 +1,30 @@
> [...]
> +    hash = "sha256-APY9x7BHehN/ipwfLhTbgISk0Yenbz/sbCVnh1wyuTI=";
>    };
>  
>    build-system = [ setuptools ];
>  
>    nativeCheckInputs = [ jsonschema ];
>  
> -  checkPhase = ''

You don't need `installCheckPhase`, just the `checkPhase`.

One nit: add `call preCheck` and `call postCheck` around the run call.
