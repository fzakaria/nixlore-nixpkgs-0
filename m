From: "Nicothekiller" <Nicothekiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firewalld-gui: gui and applet not opening due to missing python libs
Date: Thu, 25 Jun 2026 18:22:12 +0000
Message-ID: <535350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535350
X-GitHub-Login: Nicothekiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I recently changed my system to NixOS unstable. Upon doing this, I noticed that the firewall applet and the gui stopped working. Launching from the terminal shows:
```
Traceback (most recent call last):
  File "/nix/store/rkhsjynzpr8k2af42abla6fl1bc5sdl3-firewalld-2.4.2/bin/.firewall-config-wrapped", line 16, in <module>
    gi.require_version("Gtk", "3.0")
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File "/nix/store/p6rm681mdmsakp3lmhqvg66989ivdqmv-python3-3.13.13-env/lib/python3.13/site-packages/gi/__init__.py", line 150, in require_version
    raise ValueError(f"Namespace {namespace} not available")
ValueError: Namespace Gtk not available
```
Since im not an expert at this, I used an LLM to investigate for a bit. The following could be wrong, but from what I could find it seems that the .typelib files that the Python's module needs to import Gtk, Pango, and libnotify are stored in the out output of those packages. But nixpkgs automatically picks the -dev output when they're listed in buildInputs (because that's where headers live). The -dev output doesn't contain lib/girepository-1.0/, so the gobject-introspection setup hook never adds them to GI_TYPELIB_PATH.

The firewalld package also uses wrapGAppsNoGuiHook unconditionally (even with withGui = true), and wraps manually with dontWrapGApps = true, so it never gets the graphical typelib paths injected.

I tried to make an overlay for a bit but ultimately gave up after a bit and did a `git reset --hard` back to when i was still using stable. The overlay partially worked after some iterations but other libs started going missing. Here is what i was using in case anyone feels like fixing it:
```nix
# Overlay to fix firewalld GUI missing GI_TYPELIB_PATH entries
# Manually added withGui = true; and removed the firewalld-gui package while testing
# since that package just overrides the firewalld package with prev.firewalld.override { withGui = true; } 
firewalldGuiFixOverlay = final: prev: {
  firewalld = (prev.firewalld.override { withGui = true; }).overrideAttrs (old: {
    preFixup = (old.preFixup or "") + ''
      makeWrapperArgs+=(--prefix GI_TYPELIB_PATH : "${final.lib.getLib final.gtk3}/lib/girepository-1.0")
      makeWrapperArgs+=(--prefix GI_TYPELIB_PATH : "${final.lib.getLib final.pango}/lib/girepository-1.0")
      makeWrapperArgs+=(--prefix GI_TYPELIB_PATH : "${final.lib.getLib final.libnotify}/lib/girepository-1.0")
    '';
  });
};
```
### Steps to reproduce

Open firewall-config or firewall-applet on a terminal.

### Expected behaviour

Firewall-config will throw an error due to missing GTK and firewall-applet an error about libnotify.

### Screenshots

_No response_

### Relevant log output
```console
# firewall-config
Traceback (most recent call last):
  File "/nix/store/rkhsjynzpr8k2af42abla6fl1bc5sdl3-firewalld-2.4.2/bin/.firewall-config-wrapped", line 16, in <module>
    gi.require_version("Gtk", "3.0")
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File "/nix/store/p6rm681mdmsakp3lmhqvg66989ivdqmv-python3-3.13.13-env/lib/python3.13/site-packages/gi/__init__.py", line 150, in require_version
    raise ValueError(f"Namespace {namespace} not available")
ValueError: Namespace Gtk not available


# firewall-config after the partial overlay fix
Traceback (most recent call last):
  File "/nix/store/p6rm681mdmsakp3lmhqvg66989ivdqmv-python3-3.13.13-env/lib/python3.13/site-packages/gi/importer.py", line 137, in create_module
    introspection_module = get_introspection_module(namespace)
  File "/nix/store/p6rm681mdmsakp3lmhqvg66989ivdqmv-python3-3.13.13-env/lib/python3.13/site-packages/gi/module.py", line 247, in get_introspection_module
    module = IntrospectionModule(namespace, version)
  File "/nix/store/p6rm681mdmsakp3lmhqvg66989ivdqmv-python3-3.13.13-env/lib/python3.13/site-packages/gi/module.py", line 107, in __init__
    repository.require(namespace, version)
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^
gi.RepositoryError: Typelib file for namespace 'Pango', version '1.0' not found

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/53z59x070hrjx5giy5vad4pngkrngh5b-firewalld-2.4.2/bin/.firewall-config-wrapped", line 17, in <module>
    from gi.repository import Gtk, Gdk, Pango, Gio
  File "/nix/store/p6rm681mdmsakp3lmhqvg66989ivdqmv-python3-3.13.13-env/lib/python3.13/site-packages/gi/importer.py", line 139, in create_module
    raise ImportError(e) from e
ImportError: Typelib file for namespace 'Pango', version '1.0' not found


# firewall-applet
Traceback (most recent call last):
  File "/nix/store/6nqcjv7j17fhzrqfvkmn2kbmdxzrdsd2-firewalld-2.4.2/bin/.firewall-applet-wrapped", line 22, in <module>
    gi.require_version("Notify", "0.7")
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/p6rm681mdmsakp3lmhqvg66989ivdqmv-python3-3.13.13-env/lib/python3.13/site-packages/gi/__init__.py", line 150, in require_version
    raise ValueError(f"Namespace {namespace} not available")
ValueError: Namespace Notify not available
```
### Additional context

I reverted my system from unstable to stable so the metadata info will show 26.05, but the error only happens on unstable. My system uses flakes (my configs are on my github profile).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.05 (Yarara), 26.05.20260608.bd0ff2d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11"`
 - nixpkgs: `/nix/store/vlq3lnsh2xij0d9blab16pq0sr09z4nl-source`

### Notify maintainers

@Prince213

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/535350
