From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add ngi team to pycalendar packages
Date: Wed, 18 Nov 2026 12:51:05 +0000
Message-ID: <589544.rc4614169932@nixpkgs.nixlore.dev>
In-Reply-To: <589544.rc4612212500@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev> <589544.rc4612212500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544#discussion_r4614169932
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/calendaring-config/default.nix b/pkgs/development/python-modules/calendaring-config/default.nix
> @@ -42,15 +42,16 @@ buildPythonPackage (finalAttrs: {
>    ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
>  
>    meta = {
> -    changelog = "https://github.com/PyCalendar/calendaring-config/blob/${finalAttrs.src.tag}/docs/changelog.rst";
>      description = "Shared configuration file of caldav, calendaring and calendaring-jmap: format, discovery and credentials";
>      homepage = "https://github.com/pycalendar/calendaring-config";
> +    changelog = "https://github.com/PyCalendar/calendaring-config/blob/${finalAttrs.src.rev}/docs/changelog.rst";

You're right that moving `changelog` is an unnecessary style change and I reverted it, but switching from `src.tag` to `src.rev` is a real concern to prevent the URL from breaking if we switch to an unstable version (see https://github.com/NixOS/nixpkgs/pull/589544#discussion_r4613932276).
