From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3: fall back to packaged schemas for internal settings
Date: Fri, 04 Sep 2026 22:18:59 +0000
Message-ID: <507455.c5547087562@nixpkgs.nixlore.dev>
In-Reply-To: <507455@nixpkgs.nixlore.dev>
References: <507455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507455#issuecomment-5547087562
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current situation is that apps crash when the GTK code tries to instantiate the relevant GSettings schemas if they are not available from the environment or explicitly provided with `wrapGAppsHook3`.

`makeHardcodeGsettingsPatch` currently creates a patch to replace every call-site in a program instantiating the given schema IDs with a custom code that first looks up the schema in the **hardcoded** path. The runtime schema source is retained as the parent source, but is only used to resolve referenced schemas, not as a fallback for the main schema.

The idea was therefore to use `makeHardcodeGsettingsPatch` on GTK itself to fix this widespread issue in nixpkgs. This is what [the original PR](https://github.com/NixOS/nixpkgs/pull/271037) did, and this PR is based on that work.

In that PR, the author (@jtojnar[^1]), [commented](https://github.com/NixOS/nixpkgs/pull/271037#discussion_r1409920197) that checking the schemas from the environment[^2] first then falling back to the hardcoded directory might be preferable, in order to honor things like [services.desktopManager.gnome.extraGSettingsOverrides](https://search.nixos.org/options?channel=26.05&query=extraGSettingsOverrides&type=options#show=option%253Aservices.desktopManager.gnome.extraGSettingsOverrides).

This PR therefore introduces an alternative Coccinella-based patch that first tries to find the schemas through the runtime environment and falls back to the hardcoded directory when they are not found.

The reason this is introduced as an opt-in alternative, rather than directly changing `hardcode-gsettings.cocci` and consequently the behaviour of `makeHardcodeGsettingsPatch`, is that there are currently 4 other call-sites using the latter.

I agree with @jtojnar that default-first approach is preferable over hardcoded-first for GTK specifically; but I didn't want to generalize that to the other call-sites. My personal opinion is that default-first might be better as a single general policy, but I think that decision should be left to the @NixOS/gnome team.

[^1]: a member of the GNOME team
[^2]: using `g_settings_schema_source_get_default()`, see https://docs.gtk.org/gio/type_func.SettingsSchemaSource.get_default.html
