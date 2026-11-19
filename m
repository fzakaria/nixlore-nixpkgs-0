From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: Add `rules` attrset option
Date: Thu, 19 Nov 2026 13:16:42 +0000
Message-ID: <589625.rc4629247887@nixpkgs.nixlore.dev>
In-Reply-To: <589625.patch.7ac7ee9f0449@nixpkgs.nixlore.dev>
References: <589625@nixpkgs.nixlore.dev> <589625.patch.7ac7ee9f0449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589625#discussion_r4629247887
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -266,6 +262,27 @@ in
>          '';
>        };
>  
> +      rules = lib.mkOption {
> +        default = {

This is a behavior change. `default` behaves differently from setting a value; this will be overridden in 99% of configurations, unlike the old implementation.

---

What I'd recommend, instead of changing every existing setting to 99-rules, is adding this:
```nix
services.udev.rules."99-local" = cfg.extraRules;
```
Since `extraRules` is a `lib.types.lines`, NixOS will [merge the lines](https://nixos.org/manual/nixos/stable/#sec-modularity), and you end up with one big string.

Since `rules.<name>` is *also* a `lib.types.lines`, anything that sets those rules directly will also be merged, and the final file is as you would expect - neither option "wins" as you put it.

After that we can either:

- Undo all the changes in other modules, remove the warning, and let module authors slowly adopt the new rules, and deprecate this in a year or two when most modules have started using proper names.
- Rip off the plaster and enable the warning as currently suggested.

The benefit of the former is that it will also result in an improvement of the udev rules.

The benefit of the latter is that it'll be done faster.

Personally, given that this really is just about naming, I would much prefer we don't start warning about this until all of NixOS has come together to improve their udev rules. We should still add this new option, just not deprecate the old one *yet*. After that maybe post in the discourse announcements or find some other place to rally people to this cause. That'll be better for distro quality in the long term.

Ideally we could block only *new* uses of the option, while we take our time cleaning up existing ones, but sadly I don't think the module system has a way to do stateful asserts like that.

You're right that setting old configuration to `99-local` is equivalent, but we can do that behind the scenes. It doesn't add any real maintenance burden. Forcing that switch without thinking about good names for existing rules is change for changes' sake.
