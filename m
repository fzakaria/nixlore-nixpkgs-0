From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add ngi team to pycalendar packages
Date: Wed, 18 Nov 2026 18:11:00 +0000
Message-ID: <589544.rc4618678886@nixpkgs.nixlore.dev>
In-Reply-To: <589544.rc4613130924@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev> <589544.rc4613130924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544#discussion_r4618678886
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

> `src.tag` is shorter. Please leave it at that

I don't know how it's shorter, but if you're okay with this potentially breaking in the future, then alright.

```
  src = fetchFromGitHub {
    owner = "PyCalendar";
    repo = "icalendar_compatibility";
    rev = "3c4a95053415ec23a2bcd5d2e6c050d511049de3";
    hash = "sha256-rHx4wuLKSBI3/3ShxtpyyuK+iWULpbzfDN8DCNUryHg=";
  };
```

```
nix-repl> python3Packages.icalendar-compatibility.meta.changelog
error:
       … while evaluating the attribute 'icalendar-compatibility.meta.changelog'
         at /home/kuroko/nixpkgs/.wt/pycalendar/pkgs/development/python-modules/icalendar-compatibility/default.nix:51:5:
           50|     homepage = "https://icalendar-compatibility.readthedocs.io/en/latest/";
           51|     changelog = "https://github.com/PyCalendar/icalendar_compatibility/blob/${finalAttrs.src.tag}/docs/changes.rst";
             |     ^
           52|     license = lib.licenses.gpl2Plus;

       … while evaluating a path segment
         at /home/kuroko/nixpkgs/.wt/pycalendar/pkgs/development/python-modules/icalendar-compatibility/default.nix:51:77:
           50|     homepage = "https://icalendar-compatibility.readthedocs.io/en/latest/";
           51|     changelog = "https://github.com/PyCalendar/icalendar_compatibility/blob/${finalAttrs.src.tag}/docs/changes.rst";
             |                                                                             ^
           52|     license = lib.licenses.gpl2Plus;

       error: cannot coerce null to a string: null
```
