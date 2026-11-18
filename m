From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add ngi team to pycalendar packages
Date: Wed, 18 Nov 2026 11:50:24 +0000
Message-ID: <589544.rc4613431256@nixpkgs.nixlore.dev>
In-Reply-To: <589544.rc4613130924@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev> <589544.rc4613130924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544#discussion_r4613431256
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/icalendar-compatibility/default.nix b/pkgs/development/python-modules/icalendar-compatibility/default.nix
> @@ -47,10 +47,11 @@ buildPythonPackage rec {
>    pythonImportsCheck = [ "icalendar_compatibility" ];
>  
>    meta = {
> +    description = "Icalendar event information";
>      homepage = "https://icalendar-compatibility.readthedocs.io/en/latest/";
> -    changelog = "https://icalendar-compatibility.readthedocs.io/en/latest/changes.html";
> +    changelog = "https://github.com/PyCalendar/icalendar_compatibility/blob/${finalAttrs.src.rev}/docs/changes.rst";

> Why change it to `src.rev`? Asking the same question for all the other occurences.

Because `src.tag` may break if we switch to an unstable version, whereas `src.rev` will continue to work in all cases.
