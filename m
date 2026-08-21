From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glib: setup hook relocates GSettings schemas but never compiles them
Date: Fri, 21 Aug 2026 12:29:32 +0000
Message-ID: <555044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555044
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Problem

`glib`'s setup hook relocates a package's GSettings schemas but never compiles them:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/gl/glib/setup-hook.sh

```bash
glibPostInstallHook() {
    # Move gschemas in case the install flag didn't help
    if [ -d "$prefix/share/glib-2.0/schemas" ]; then
        mkdir -p "${!outputLib}/share/gsettings-schemas/$name/glib-2.0"
        mv "$prefix/share/glib-2.0/schemas" "${!outputLib}/share/gsettings-schemas/$name/glib-2.0/"
    fi

    addToSearchPath GSETTINGS_SCHEMAS_PATH "${!outputLib}/share/gsettings-schemas/$name"
}
```

Nothing else in nixpkgs compiles them either, so every package has to remember to call
`glib-compile-schemas` itself. Currently ~45 packages do, in a `postInstall`/`preFixup`
that is identical everywhere:

```nix
postInstall = ''
  glib-compile-schemas $out/share/glib-2.0/schemas
'';
```

Packages using Meson usually get it for free via `gnome.post_install()`, which is
probably why this has gone unnoticed — it is the non-Meson packages, and the Meson ones
that do not call `gnome.post_install()`, that silently ship uncompiled schemas.

Forgetting is silent at build time and only shows up at runtime:

```
GLib-GIO-ERROR **: Settings schema 'org.example.app' is not installed
```

### Proposal

Compile in the hook that already relocates the schemas, since it is the one place that
knows the final directory:

```bash
    # Compile the schemas we just relocated, so packages do not each have to
    # remember to do it.
    local schemaDir="${!outputLib}/share/gsettings-schemas/$name/glib-2.0/schemas"
    if [ -z "${dontCompileGSettingsSchemas:-}" ] && [ -d "$schemaDir" ]; then
        if [ -n "$(find "$schemaDir" -name '*.gschema.xml' -o -name '*.gschema.override' 2>/dev/null)" ]; then
            if command -v glib-compile-schemas > /dev/null; then
                echo "Compiling GSettings schemas in $schemaDir"
                glib-compile-schemas "$schemaDir"
            else
                echo "glib setup-hook: GSettings schemas found in $schemaDir but" \
                     "glib-compile-schemas is not on PATH; add glib to nativeBuildInputs" >&2
            fi
        fi
    fi
```

### Notes

- Related: #1455 proposed the per-package schema directory back in 2014 and that half was
  implemented — this is the compilation half that never was.

cc @bobby285271 @jtojnar @nekowinston @theCapypara @thunze

---
GitHub: https://github.com/NixOS/nixpkgs/issues/555044
