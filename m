From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix(meld): fix double wrapping
Date: Tue, 03 Feb 2026 09:32:01 +0000
Message-ID: <486500.c3840158147@nixpkgs.nixlore.dev>
In-Reply-To: <486500@nixpkgs.nixlore.dev>
References: <486500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486500#issuecomment-3840158147
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> meld segfaults when DISPLAY is not set.

Not sure what this has to do with double wrapping.

Change looks good, though:

### Before

```shell
makeCWrapper '/nix/store/pxkrj707s6a1al5hvihd0daza9jam2g6-meld-3.23.1/bin/..meld-wrapped-wrapped' \
    --inherit-argv0 \
    --prefix 'PATH' ':' '/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin:/nix/store/pxkrj707s6a1al5hvihd0daza9jam2g6-meld-3.23.1/bin' \
    --set 'PYTHONNOUSERSITE' 'true'

makeCWrapper '/nix/store/pxkrj707s6a1al5hvihd0daza9jam2g6-meld-3.23.1/bin/.meld-wrapped' \
    --inherit-argv0 \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/y6g997yn1jkg03lb9j2y5gih7ljxkg5s-dconf-0.49.0-lib/lib/gio/modules' \
    --set 'GDK_PIXBUF_MODULE_FILE' '/nix/store/cpfmyd7q4v4vz3b02x1c8ym2303xw6ll-librsvg-2.61.3/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache' \
    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/ardc48431c6fl1wjqcvjdngp2wd7aqpq-gsettings-desktop-schemas-49.1/share/gsettings-schemas/gsettings-desktop-schemas-49.1:/nix/store/cg89xd93ldyjwxjw05zzpgs1yr3nzj9c-gtk
+3-3.24.51/share/gsettings-schemas/gtk+3-3.24.51:/nix/store/pxkrj707s6a1al5hvihd0daza9jam2g6-meld-3.23.1/share/gsettings-schemas/meld-3.23.1' \
    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/pxkrj707s6a1al5hvihd0daza9jam2g6-meld-3.23.1/share' \
    --prefix 'GI_TYPELIB_PATH' ':' '/nix/store/fgzpllmvbk3l258j0f3ib7k44lksbqnp-glib-2.86.3/lib/girepository-1.0:/nix/store/1rpz7d45m98k1hdrxjy7p9ip0yqfzklv-gobject-introspection-1.86.0/lib/girepository-1.0:/nix
/store/izs6bs8fflbyg7djv7p1c753jyinxvx3-gdk-pixbuf-2.44.4/lib/girepository-1.0:/nix/store/cpfmyd7q4v4vz3b02x1c8ym2303xw6ll-librsvg-2.61.3/lib/girepository-1.0:/nix/store/njkxckivma0x8j25pkm990z0vi0v4wdc-at-spi2-
core-2.58.2/lib/girepository-1.0:/nix/store/ardc48431c6fl1wjqcvjdngp2wd7aqpq-gsettings-desktop-schemas-49.1/lib/girepository-1.0:/nix/store/vcxhs9a9ywm72vcxci2rfjgrmqw32mdl-harfbuzz-12.3.0/lib/girepository-1.0:/
nix/store/pv79l02aklsd6sjh9wxrs9ip3k0a5rln-pango-1.57.0/lib/girepository-1.0:/nix/store/cg89xd93ldyjwxjw05zzpgs1yr3nzj9c-gtk+3-3.24.51/lib/girepository-1.0:/nix/store/97cl95m767lm26badx3q3dn79sdj34qb-gtksourcevi
ew-4.8.4/lib/girepository-1.0:/nix/store/mzamkswqv7dwd17hcgbws25c266dyjb0-gobject-introspection-wrapped-1.86.0/lib/girepository-1.0'
```

### After

```shell
makeCWrapper '/nix/store/77zzik96x6nz9cdphg5502azjnvyyy3i-meld-3.23.1/bin/.meld-wrapped' \
    --inherit-argv0 \
    --prefix 'PATH' ':' '/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin:/nix/store/77zzik96x6nz9cdphg5502azjnvyyy3i-meld-3.23.1/bin' \
    --set 'PYTHONNOUSERSITE' 'true' \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/y6g997yn1jkg03lb9j2y5gih7ljxkg5s-dconf-0.49.0-lib/lib/gio/modules' \
    --set 'GDK_PIXBUF_MODULE_FILE' '/nix/store/cpfmyd7q4v4vz3b02x1c8ym2303xw6ll-librsvg-2.61.3/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache' \
    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/ardc48431c6fl1wjqcvjdngp2wd7aqpq-gsettings-desktop-schemas-49.1/share/gsettings-schemas/gsettings-desktop-schemas-49.1:/nix/store/cg89xd93ldyjwxjw05zzpgs1yr3nzj9c-gtk
+3-3.24.51/share/gsettings-schemas/gtk+3-3.24.51:/nix/store/77zzik96x6nz9cdphg5502azjnvyyy3i-meld-3.23.1/share/gsettings-schemas/meld-3.23.1' \
    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/77zzik96x6nz9cdphg5502azjnvyyy3i-meld-3.23.1/share' \
    --prefix 'GI_TYPELIB_PATH' ':' '/nix/store/fgzpllmvbk3l258j0f3ib7k44lksbqnp-glib-2.86.3/lib/girepository-1.0:/nix/store/1rpz7d45m98k1hdrxjy7p9ip0yqfzklv-gobject-introspection-1.86.0/lib/girepository-1.0:/nix
/store/izs6bs8fflbyg7djv7p1c753jyinxvx3-gdk-pixbuf-2.44.4/lib/girepository-1.0:/nix/store/cpfmyd7q4v4vz3b02x1c8ym2303xw6ll-librsvg-2.61.3/lib/girepository-1.0:/nix/store/njkxckivma0x8j25pkm990z0vi0v4wdc-at-spi2-
core-2.58.2/lib/girepository-1.0:/nix/store/ardc48431c6fl1wjqcvjdngp2wd7aqpq-gsettings-desktop-schemas-49.1/lib/girepository-1.0:/nix/store/vcxhs9a9ywm72vcxci2rfjgrmqw32mdl-harfbuzz-12.3.0/lib/girepository-1.0:/
nix/store/pv79l02aklsd6sjh9wxrs9ip3k0a5rln-pango-1.57.0/lib/girepository-1.0:/nix/store/cg89xd93ldyjwxjw05zzpgs1yr3nzj9c-gtk+3-3.24.51/lib/girepository-1.0:/nix/store/97cl95m767lm26badx3q3dn79sdj34qb-gtksourcevi
ew-4.8.4/lib/girepository-1.0:/nix/store/mzamkswqv7dwd17hcgbws25c266dyjb0-gobject-introspection-wrapped-1.86.0/lib/girepository-1.0'
```
