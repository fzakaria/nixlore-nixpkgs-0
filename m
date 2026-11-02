From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qtile-extras: fix tests with pytest 9
Date: Mon, 02 Nov 2026 00:14:19 +0000
Message-ID: <579639.rc4437953595@nixpkgs.nixlore.dev>
In-Reply-To: <579639.rc4433125137@nixpkgs.nixlore.dev>
References: <579639@nixpkgs.nixlore.dev> <579639.rc4433125137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579639#discussion_r4437953595
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile-extras/default.nix b/pkgs/development/python-modules/qtile-extras/default.nix
> @@ -85,10 +85,29 @@ buildPythonPackage (finalAttrs: {
> [...]
> +      ${
> +        lib.optionalString (finalAttrs.disabledTests != [ ])
> +          "-k '${lib.concatMapStringsSep " and " (t: "not (${t})") finalAttrs.disabledTests}'"
> +      } \
> +      ${lib.escapeShellArgs finalAttrs.pytestFlags}
> +
> +    runHook postCheck
> +  '';

You're right, fixed
