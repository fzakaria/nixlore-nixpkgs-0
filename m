From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add ngi team to pycalendar packages
Date: Wed, 18 Nov 2026 12:31:33 +0000
Message-ID: <589544.rc4613932276@nixpkgs.nixlore.dev>
In-Reply-To: <589544.rc4613130924@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev> <589544.rc4613130924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544#discussion_r4613932276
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

That's [what `fetchgit` does](https://github.com/NixOS/nixpkgs/blob/d465ee97a081acd8b9d0c789579e0398982344da/doc/build-helpers/fetchers.chapter.md#fetchgit-fetchgit) under the hood:

> If you want to fetch a tag you should pass the `tag` parameter instead of `rev` which has the same effect as setting `rev = "refs/tags"/${version}"`.
> This is safer than just setting `rev = version` w.r.t. possible branch and tag name conflicts.

So this refers to the real tags, as opposed to branches with the same tag name. But [the resulting URL](https://github.com/PyCalendar/icalendar_compatibility/blob/refs/tags/v0.1.5/docs/changes.rst) still works:

```
nix-repl> python3Packages.icalendar-compatibility.meta.changelog
"https://github.com/PyCalendar/icalendar_compatibility/blob/refs/tags/v0.1.5/docs/changes.rst"
```

If we're using `rev`, in the changelog `refs/tags"/${version}` will be replaced by that `rev` and [the resulting URL](https://github.com/PyCalendar/icalendar_compatibility/blob/3c4a95053415ec23a2bcd5d2e6c050d511049de3/docs/changes.rst) will still work as well.

```
nix-repl> python3Packages.icalendar-compatibility.meta.changelog
"https://github.com/PyCalendar/icalendar_compatibility/blob/3c4a95053415ec23a2bcd5d2e6c050d511049de3/docs/changes.rst"
```
