From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare: add 10.rebuild-nixos-tests label
Date: Tue, 02 Sep 2025 19:30:46 +0000
Message-ID: <439255.rc2316978279@nixpkgs.nixlore.dev>
In-Reply-To: <439255.rc2316739388@nixpkgs.nixlore.dev>
References: <439255@nixpkgs.nixlore.dev> <439255.rc2316739388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439255#discussion_r2316978279
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/outpaths.nix b/ci/eval/outpaths.nix
> @@ -59,9 +60,15 @@ let
>            __allowFileset = false;
>          };
>        };
> +
> +  nixosJobs = import (path + "/nixos/release.nix") {
> +    inherit attrNamesOnly;
> +    supportedSystems = if systems == null then [ builtins.currentSystem ] else systems;

Yeah, sure, let's skip it then. I don't want to give you a headache over seconds of CI time :)
