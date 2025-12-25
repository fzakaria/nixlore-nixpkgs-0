From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildHomeAssistantComponent: reintroduce nativeCheckInputs
Date: Thu, 25 Dec 2025 16:22:37 +0000
Message-ID: <473565.rc2647149151@nixpkgs.nixlore.dev>
In-Reply-To: <473565.patch.cd55c6a8fcd9@nixpkgs.nixlore.dev>
References: <473565@nixpkgs.nixlore.dev> <473565.patch.cd55c6a8fcd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473565#discussion_r2647149151
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/oref_alert/package.nix b/pkgs/servers/home-assistant/custom-components/oref_alert/package.nix
> @@ -13,13 +13,13 @@
>  buildHomeAssistantComponent rec {
>    owner = "amitfin";
>    domain = "oref_alert";
> -  version = "4.2.1";

@r-ryantm upgraded the `oref_alert` component in #469000 because the tests did not run.

This new version of `oref_alert` has significant problems because it relies on the [new deferred annotations feature](https://docs.python.org/3.14/whatsnew/3.14.html#whatsnew314-deferred-annotations) in Python 3.14 . The default Python is still 3.13 in nixpkgs and because of that we very quickly hit `NameError: name 'x' is not defined` problems (due to ignored `imports`) in `oref_alert` which breaks tests and very likely runtime code as well (I wasn't able to verify this).

Unfortunately, tests in `oref_alert` 4.2.1 are not trivial to fix and because of that I propose we revert the version bump for the time being.

cc: @mweinelt 


P.s.: Here's how I attempted to fix tests in `oref_alert`:

1. Replace all occurrences of `if TYPE_CHECKING:` with `if True:` to make sure that all `import`s actually execute. Unfortunately, that exposed another failure: `ImportError: cannot import name 'OrefAlertConfigEntry' from partially initialized module 'custom_components.oref_alert' (most likely due to a circular import) (/build/source/custom_components/oref_alert/__init__.py)`. I decided that this rabbit hole is too deep and stopped here.

2. I then tried to disable tests and just do an import check of the `custom_components.oref_alert` package, which resulted in `ModuleNotFoundError: No module named 'homeassistant'`, at which point I decided again that disabling tests and risking a broken package isn't worth it and reverted the #469000 bump.
