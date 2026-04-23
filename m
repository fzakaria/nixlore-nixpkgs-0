From: "biggaeh" <biggaeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netbox 4.5.7: broken with django-tables2 3.0.0 (TemplateSyntaxError: querystring tag renamed)
Date: Thu, 23 Apr 2026 17:15:24 +0000
Message-ID: <512843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512843
X-GitHub-Login: biggaeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`pkgs.netbox` (4.5.7) is packaged with `django-tables2` 3.0.0, but netbox 4.5.7's templates still use the django-tables2 2.x template tag API.
This causes a `TemplateSyntaxError` on every page that renders a table (e.g. `/dcim/devices/`), making the application effectively unusable.

### Steps to reproduce

Installing netbox from NixOS channel: `nixos-unstable` gives you:
- netbox: 4.5.7
- django-tables2: 3.0.0
- Django: 5.2.12
- Python: 3.13.12

### Expected behaviour

calling https://netbox.domain/users/users/ should display a list of users.

### Screenshots

_No response_

### Relevant log output
```console
django.template.exceptions.TemplateSyntaxError:
Could not parse the remainder: '=''' from 'table.prefixed_order_by_field='''
```
### Additional context

#### Root Cause

django-tables2 3.0.0 renamed the `{% querystring %}` template tag to `{% querystring_replace %}`. netbox 4.5.7 still uses the old name in its templates:

- `netbox/templates/inc/table.html`: `{% querystring table.prefixed_order_by_field=column.order_by_alias.next %}`
- `netbox/templates/inc/table_htmx.html`: `{% querystring table.prefixed_order_by_field='' %}

#### Fix

Either:
- Update netbox to 4.5.8 if that release fixes the template syntax, or
- Pin `django-tables2` to `<3.0` in the netbox package until a compatible netbox release is available

#### Workaround
In your flake, create `pkgs-unstable` with an overlay that patches the templates and wraps netbox in `lib.makeOverridable` so the patch survives the `.override { plugins }` call the NixOS module applies internally:
```nix
pkgs-unstable = import nixpkgs-unstable {
  inherit system;
  overlays = [(final: prev: {
    netbox = lib.makeOverridable (
      args:
      (prev.netbox.override args).overrideAttrs (old: {
        postPatch = (old.postPatch or "") + ''
          for f in netbox/templates/inc/table.html \
                   netbox/templates/inc/table_htmx.html; do
            [ -f "$f" ] && substituteInPlace "$f" \
              --replace "querystring table.prefixed_order_by_field=" \
                        "querystring_replace table.prefixed_order_by_field="
          done
        '';
      })
    ) { };
  })];
};
```
Note: a simple `overrideAttrs` on `services.netbox.package` is not sufficient because the NixOS netbox module internally applies `.override { plugins }` after our `overrideAttrs`, which discards the patch. The `lib.makeOverridable` wrapper is required to re-apply `overrideAttrs` on each `.override` call.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.13-2-pve, NixOS, 25.11 (Xantusia), 25.11.20260421.10e7ad5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/ds6zw8983xm46y10dq7aswqkgmry968q-source`

### Notify maintainers

@minijackson @RaitoBezarius @transcaffeine
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512843
