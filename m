From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapGAppsHook: don't clobber XDG_DATA_DIRS default
Date: Thu, 30 Jul 2026 19:08:41 +0000
Message-ID: <547492.rc3685523775@nixpkgs.nixlore.dev>
In-Reply-To: <547492.patch.f97de6d7cdb4@nixpkgs.nixlore.dev>
References: <547492@nixpkgs.nixlore.dev> <547492.patch.f97de6d7cdb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547492#discussion_r3685523775
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh b/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
> @@ -14,6 +14,16 @@ gappsWrapperArgsHook() {
> [...]
> +    # Per the XDG Base Directories Specification, XDG_DATA_DIRS
> +    # defaults to /usr/local/share/:/usr/share/ if unset.  To preserve
> +    # the transparency of the wrapper, continue including these paths
> +    # if XDG_DATA_DIRS is not set outside the wrapper.  This is
> +    # important for programs to work properly on non-NixOS systems
> +    # where these paths exist.
> +    if [ -n "$GSETTINGS_SCHEMAS_PATH" ] || [ -d "${prefix:?}/share" ]; then
> +        gappsWrapperArgs+=(--set-default XDG_DATA_DIRS /usr/local/share/:/usr/share/)

We could also simplify this and do it unconditionally.  Should be correct according to the spec, but maybe feels less nice to be touching it at all if we're not doing anything with it?  Maintainer's call I think.
