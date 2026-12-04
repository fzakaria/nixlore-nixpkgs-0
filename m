From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiple-outputs.sh: move gi-docgen docs automatically
Date: Fri, 04 Dec 2026 01:00:53 +0000
Message-ID: <482888.r6181393879@nixpkgs.nixlore.dev>
In-Reply-To: <482888@nixpkgs.nixlore.dev>
References: <482888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482888#pullrequestreview-6181393879
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This breaks glib. The glib built without introspection that's a transitive dependency of the final glib, to be specific.

```
failed to produce output path for output 'devdoc'
```

My analysis so far is the following: The hook introduced in this PR together with the removals of the corresponding manual `postFixup` parts rely on the incorrect assumption that, if there's no `*devhelp*` in `share/doc`, none of `share/doc` should end up in `$devdoc`. This assumption is false for at least `glib.override { withIntrospection = false; }`, which is a transitive dependency of `glib` via `gobject-introspection` (leaving out some cross details for simplicity here). This is because glib also builds some additional HTML documentation besides the gi-docgen docs ([example](https://gitlab.gnome.org/GNOME/glib/-/blob/2.90.1/docs/reference/gio/meson.build?ref_type=tags#L31-48)), which lands in `share/doc`, and this additional HTML documentation is the only documentation landing in `share/doc` when building without introspection. Now, because this documentation doesn't end up in `$devdoc` anymore due to the removal of the relevant parts in `postFixup`, building glib without introspection currently fails with `failed to produce output path for output 'devdoc'`.

Do you mind briefly explaining how this PR was tested? Asking because I could imagine this not being the only case where the new logic makes an incorrect assumption about which output package definitions expect `share/doc` contents to end up in. Ideally, at least all modified packages would still build and their outputs would be equivalent to those before the changes made in this PR.

That said, I do appreciate the attempt at automating this kind of logic, although I'm not sure it can be done as cleanly as proposed here because of the aforementioned problem of non-gi-docgen documentation potentially ending up `share/doc`. Unfortunately I haven't had the time (until now, as I was made aware that glib fails to build on staging) to take a closer look at these changes.
