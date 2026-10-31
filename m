From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qtile-extras: fix tests with pytest 9
Date: Sat, 31 Oct 2026 20:05:09 +0000
Message-ID: <579639.rc4433125137@nixpkgs.nixlore.dev>
In-Reply-To: <579639.patch.2a9e6891e3b8@nixpkgs.nixlore.dev>
References: <579639@nixpkgs.nixlore.dev> <579639.patch.2a9e6891e3b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579639#discussion_r4433125137
X-GitHub-Login: Sigmanificient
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

This hunk seems like the wrong approach the problem, we shouldn't be recreating the checkPhase
