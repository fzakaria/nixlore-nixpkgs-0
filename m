From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mopidy: 3.4.2 -> 4.0.5
Date: Mon, 20 Jul 2026 12:40:04 +0000
Message-ID: <543550.rc3614322917@nixpkgs.nixlore.dev>
In-Reply-To: <543550.rc3613874012@nixpkgs.nixlore.dev>
References: <543550@nixpkgs.nixlore.dev> <543550.rc3613874012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543550#discussion_r3614322917
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/notify.nix b/pkgs/applications/audio/mopidy/notify.nix
> @@ -17,6 +17,11 @@ pythonPackages.buildPythonApplication (finalAttrs: {
>      hash = "sha256-oAOJvonDDmtpmzgu8Y+BczuLYpfrVlwASIFOW7rhZ94=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace mopidy_notify/frontend.py \
> +      --replace-fail 'from mopidy.core.listener import CoreListener' 'from mopidy.core import CoreListener'

Mopidy 4 no longer provides `mopidy.core.listener`; it exports `CoreListener` from `mopidy.core`. Without this substitution, `mopidy-notify` fails to import. I added an inline comment documenting the compatibility reason and removal condition.
