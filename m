From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add ngi team to pycalendar packages
Date: Wed, 18 Nov 2026 18:03:14 +0000
Message-ID: <589544.rc4618587423@nixpkgs.nixlore.dev>
In-Reply-To: <589544.patch.fe207b8e997e@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev> <589544.patch.fe207b8e997e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544#discussion_r4618587423
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/icalendar-searcher/default.nix b/pkgs/development/python-modules/icalendar-searcher/default.nix
> @@ -41,13 +41,14 @@ buildPythonPackage rec {
> [...]
>      pytestCheckHook
>    ]
> -  ++ lib.concatAttrValues optional-dependencies;
> +  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
>  
>    meta = {
> -    changelog = "https://github.com/PyCalendar/icalendar-searcher/blob/${src.tag}/CHANGELOG.md";
> +    changelog = "https://github.com/PyCalendar/icalendar-searcher/blob/${finalAttrs.src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/PyCalendar/icalendar-searcher/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
