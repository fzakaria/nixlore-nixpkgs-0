From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add ngi team to pycalendar packages
Date: Wed, 18 Nov 2026 18:24:04 +0000
Message-ID: <589544.rc4618837453@nixpkgs.nixlore.dev>
In-Reply-To: <589544.rc4618595166@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev> <589544.rc4618595166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544#discussion_r4618837453
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/x-wr-timezone/default.nix b/pkgs/development/python-modules/x-wr-timezone/default.nix
> @@ -48,10 +48,12 @@ buildPythonPackage rec {
>    pythonImportsCheck = [ "x_wr_timezone" ];
>  
>    meta = {
> -    changelog = "https://github.com/PyCalendar/x-wr-timezone/blob/${src.tag}/README.rst#changelog";
> +    changelog = "https://github.com/PyCalendar/x-wr-timezone/blob/${finalAttrs.src.rev}/README.rst#changelog";
>      description = "Convert calendars using X-WR-TIMEZONE to standard ones";
>      homepage = "https://github.com/PyCalendar/x-wr-timezone";
> +    mainProgram = "x-wr-timezone";

Okay, but I just want to note that style changes like this are unproductive, which is why I dropped mine previously. As per the the [contributing documentation](https://github.com/NixOS/nixpkgs/blob/05a3fa34b19a2de13b923fab483f41d95b89af76/CONTRIBUTING.md#syntax):

```
- Any style choices not covered here but that can be expressed as general rules should be left at the discretion of the authors of changes and _not_ commented in reviews.
  The purpose of this is:
   - to avoid churn as contributors with different style preferences undo each other's changes,
   - to ensure that style rules are written down and consistent (and can thus be followed when authoring changes, reducing review cycles),
   - and to encourage reviews to focus on more impactful considerations.
```
