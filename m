From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium: init at 0.20.3
Date: Tue, 13 Oct 2026 11:52:15 +0000
Message-ID: <498572.c6144920348@nixpkgs.nixlore.dev>
In-Reply-To: <498572@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572#issuecomment-6144920348
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lveneris I've got the same error, but I was able to get past that one. The next issue was regarding a Python patch that's being applied by this PR but it's already in `nixpkgs`, so I've got past that one too doing this in an overlay:

```nix
f: p: 

{
  helium =
    let
      heliumPkgs = inputs.nixpkgs-helium.legacyPackages.${system};
      upstream = heliumPkgs.helium;
    in
    upstream.override {
      newScope = scope: heliumPkgs.newScope (scope // {
        mkChromiumDerivation = args: (upstream.mkDerivation args).overrideAttrs (old: {
          # Helium applies its own system-Python patch later in postPatch.
          patches = p.lib.filter (patch: !(p.lib.hasSuffix
            "chromium-153-revert-DEPS-use-DEPS-provided-python-instead-of-a-system-one.patch"
            (toString patch))) old.patches;
          # Temporary workaround: Helium's pruning also removes the TypeScript patch.
          prePatch = (old.prePatch or "") + ''
            cp third_party/typescript/linux-amd64/3pp/patches/typescript_native_preview.patch \
              "$TMPDIR/helium-typescript-native-preview.patch"
          '';
          postPatch = p.lib.replaceStrings
            [ "--input=../3pp/patches/typescript_native_preview.patch" ]
            [ ''--input="$TMPDIR/helium-typescript-native-preview.patch"'' ]
            old.postPatch;
        });
      });
    };
}
```

But after ~3 hours building, it failed with this error:

```console
helium-unwrapped> substituteStream() in derivation helium-unwrapped-155.0.8059.39: ERROR: pattern @@PACKAGE doesn't match anything in file '/nix/store/vcx4fdasjigy28xi7i0ckj0sfrqpxh7l-helium-unwrapped-155.0.8059.39/share/applications/helium-browser.desktop'
error: Cannot build '/nix/store/0ml1ny69fwz46mky3rjbbvdv4qar4cw9-helium-unwrapped-155.0.8059.39.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/0yxzgzgn8vh1k162n7qgx16p1ya6zp30-helium-unwrapped-155.0.8059.39-sandbox
         /nix/store/vcx4fdasjigy28xi7i0ckj0sfrqpxh7l-helium-unwrapped-155.0.8059.39
       Last 25 log lines:
       > mkdir: created directory '/nix/store/vcx4fdasjigy28xi7i0ckj0sfrqpxh7l-helium-unwrapped-155.0.8059.39/share/icons/hicolor'
       > mkdir: created directory '/nix/store/vcx4fdasjigy28xi7i0ckj0sfrqpxh7l-helium-unwrapped-155.0.8059.39/share/icons/hicolor/128x128'
       > mkdir: created directory '/nix/store/vcx4fdasjigy28xi7i0ckj0sfrqpxh7l-helium-unwrapped-155.0.8059.39/share/icons/hicolor/128x128/apps'
       > 'chrome/app/theme/chromium/product_logo_128.png' -> '/nix/store/vcx4fdasjigy28xi7i0ckj0sfrqpxh7l-helium-unwrapped-155.0.8059.39/share/icons/hicolor/128x128/apps/helium.png'
       > 2
       > mkdir: created directory '/nix/store/vcx4fdasjigy28xi7i0ckj0sfrqpxh7l-helium-unwrapped-155.0.8059.39/share/icons/hicolor/16x16'
       > mkdir: created directory '/nix/store/vcx4fdasjigy28xi7i0ckj0sfrqpxh7l-helium-unwrapped-155.0.8059.39/share/icons/hicolor/16x16/apps'
       > 'chrome/app/theme/chromium/product_logo_16.png' -> '/nix/store/vcx4fdasjigy28xi7i0ckj0sfrqpxh7l-helium-unwrapped-155.0.8059.39/share/icons/hicolor/16x16/apps/helium.png'
       > 2
       > mkdir: created directory '/nix/store/vcx4fdasjigy28xi7i0ckj0sfrqpxh7l-helium-unwrapped-155.0.8059.39/share/icons/hicolor/24x24'
       > mkdir: created directory '/nix/store/vcx4fdasjigy28xi7i0ckj0sfrqpxh7l-helium-unwrapped-155.0.8059.39/share/icons/hicolor/24x24/apps'
       > 'chrome/app/theme/chromium/product_logo_24.png' -> '/nix/store/vcx4fdasjigy28xi7i0ckj0sfrqpxh7l-helium-unwrapped-155.0.8059.39/share/icons/hicolor/24x24/apps/helium.png'
       > 3
       > mkdir: created directory '/nix/store/vcx4fdasjigy28xi7i0ckj0sfrqpxh7l-helium-unwrapped-155.0.8059.39/share/icons/hicolor/256x256'
       > mkdir: created directory '/nix/store/vcx4fdasjigy28xi7i0ckj0sfrqpxh7l-helium-unwrapped-155.0.8059.39/share/icons/hicolor/256x256/apps'
       > 'chrome/app/theme/chromium/product_logo_256.png' -> '/nix/store/vcx4fdasjigy28xi7i0ckj0sfrqpxh7l-helium-unwrapped-155.0.8059.39/share/icons/hicolor/256x256/apps/helium.png'
       > 2
       > mkdir: created directory '/nix/store/vcx4fdasjigy28xi7i0ckj0sfrqpxh7l-helium-unwrapped-155.0.8059.39/share/icons/hicolor/48x48'
       > mkdir: created directory '/nix/store/vcx4fdasjigy28xi7i0ckj0sfrqpxh7l-helium-unwrapped-155.0.8059.39/share/icons/hicolor/48x48/apps'
       > 'chrome/app/theme/chromium/product_logo_48.png' -> '/nix/store/vcx4fdasjigy28xi7i0ckj0sfrqpxh7l-helium-unwrapped-155.0.8059.39/share/icons/hicolor/48x48/apps/helium.png'
       > 2
       > mkdir: created directory '/nix/store/vcx4fdasjigy28xi7i0ckj0sfrqpxh7l-helium-unwrapped-155.0.8059.39/share/icons/hicolor/64x64'
       > mkdir: created directory '/nix/store/vcx4fdasjigy28xi7i0ckj0sfrqpxh7l-helium-unwrapped-155.0.8059.39/share/icons/hicolor/64x64/apps'
       > 'chrome/app/theme/chromium/product_logo_64.png' -> '/nix/store/vcx4fdasjigy28xi7i0ckj0sfrqpxh7l-helium-unwrapped-155.0.8059.39/share/icons/hicolor/64x64/apps/helium.png'
       > substituteStream() in derivation helium-unwrapped-155.0.8059.39: ERROR: pattern @@PACKAGE doesn't match anything in file '/nix/store/vcx4fdasjigy28xi7i0ckj0sfrqpxh7l-helium-unwrapped-155.0.8059.39/share/applications/helium-browser.desktop'
       For full logs, run:
         nix log /nix/store/0ml1ny69fwz46mky3rjbbvdv4qar4cw9-helium-unwrapped-155.0.8059.39.drv
error: Cannot build '/nix/store/g29sknf3ldx0zwdwfy1kkap9p8r7n4yj-helium-155.0.8059.39.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/b844vnmsldlz3s7s99d1cwqyqmyvsd82-helium-155.0.8059.39-sandbox
         /nix/store/n8s7jrxsc8n7dr8mb3b0mhl9wlzckfhi-helium-155.0.8059.39
```

I've got another change lined up to try and fix this. Will compile it and report back in a few hours 😅 

---

EDIT: having some hardware issues with my cooler, so I had to stop this build before my CPU burns 🔥 

EDIT 2: left it building on my laptop now, but it is much slower so it'll take about 8/9 hours at the current pace.
