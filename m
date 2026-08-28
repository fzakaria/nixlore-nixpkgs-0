From: "Gleohlut" <Gleohlut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: font-manager
Date: Fri, 28 Aug 2026 10:51:01 +0000
Message-ID: <557355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557355
X-GitHub-Login: Gleohlut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Steps to reproduce:

On current nixos-unstable:

nix build nixpkgs#font-manager

Alternatively, font-manager fails while rebuilding a NixOS configuration that includes the package:

nh os switch

The package fails during Vala compilation.

Relevant log output:

font-manager> ../src/font-manager/Collections.vala:543.48-543.78: error: use `new' operator to create new objects
font-manager>   543 |             var gtk_drag_icon = (Gtk.DragIcon) Gtk.DragIcon.get_for_drag(drag);
font-manager>       |                                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

font-manager> ../src/font-manager/FontList.vala:672.48-672.78: error: use `new' operator to create new objects
font-manager>   672 |             var gtk_drag_icon = (Gtk.DragIcon) Gtk.DragIcon.get_for_drag(drag);
font-manager>       |                                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

font-manager> Compilation failed: 2 error(s), 22 warning(s)

Additional context:

font-manager 0.9.4 appears to be incompatible with the newer Vala/GTK stack currently in nixos-unstable.

The affected source occurs in:

src/font-manager/Collections.vala
src/font-manager/FontList.vala

Other distributions have encountered the same issue and patched these calls to use the Vala object-construction syntax.

The equivalent fix appears to be:

- var gtk_drag_icon = (Gtk.DragIcon) Gtk.DragIcon.get_for_drag(drag);
+ var gtk_drag_icon = new Gtk.DragIcon.get_for_drag(drag);

The same replacement is needed in both files.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/343681174

### Relevant log output

```console
font-manager> ../src/font-manager/Collections.vala:543.48-543.78: error: use `new' operator to create new objects
font-manager> 543 | var gtk_drag_icon = (Gtk.DragIcon) Gtk.DragIcon.get_for_drag(drag);
font-manager> | ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

font-manager> ../src/font-manager/FontList.vala:672.48-672.78: error: use `new' operator to create new objects
font-manager> 672 | var gtk_drag_icon = (Gtk.DragIcon) Gtk.DragIcon.get_for_drag(drag);
font-manager> | ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

font-manager> Compilation failed: 2 error(s), 22 warning(s)
```

### Additional context

font-manager 0.9.4 appears to be incompatible with the newer Vala/GTK stack currently in nixos-unstable.

The affected source occurs in:

src/font-manager/Collections.vala
src/font-manager/FontList.vala

Other distributions have encountered the same issue and patched these calls to use the Vala object-construction syntax.

The equivalent fix appears to be:

    var gtk_drag_icon = (Gtk.DragIcon) Gtk.DragIcon.get_for_drag(drag);

    var gtk_drag_icon = new Gtk.DragIcon.get_for_drag(drag);

The same replacement is needed in both files.

### System metadata

nixos-version:
26.11.20260826.9fbb54b

Architecture:
x86_64-linux

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/557355
