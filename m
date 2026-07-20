From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mopidy: 3.4.2 -> 4.0.5
Date: Mon, 20 Jul 2026 11:21:40 +0000
Message-ID: <543550.rc3613874012@nixpkgs.nixlore.dev>
In-Reply-To: <543550.patch.2dba78cf06c7@nixpkgs.nixlore.dev>
References: <543550@nixpkgs.nixlore.dev> <543550.patch.2dba78cf06c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543550#discussion_r3613874012
X-GitHub-Login: ruuda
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

Why is this needed?
