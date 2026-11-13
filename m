From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omasnap: init at 1.26.3
Date: Fri, 13 Nov 2026 23:47:01 +0000
Message-ID: <587644.rc4569968773@nixpkgs.nixlore.dev>
In-Reply-To: <587644.rc4567745667@nixpkgs.nixlore.dev>
References: <587644@nixpkgs.nixlore.dev> <587644.rc4567745667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587644#discussion_r4569968773
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omasnap/package.nix b/pkgs/by-name/om/omasnap/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +    }:$PATH"
> +    export FONTCONFIG_FILE=${
> +      makeFontsConf {
> +        fontDirectories = [ liberation_ttf ];
> +        includes = [ "${fontconfig.out}/etc/fonts/conf.d" ];
> +      }
> +    }
> +    QT_QPA_PLATFORM=offscreen ./omasnap_tests

Yes — switched to `ctestCheckHook` (and dropped `ninja` so `ninjaCheckPhase` doesn't shadow it) with the sandbox setup in `preCheck`.
