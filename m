From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_onlyoffice-documentserver:_all_conversions_to_PDF_fail_?= =?utf-8?q?=E2=80=94_font=5Fselection.bin_is_not_next_to_the_x2t_binary?=
Date: Tue, 04 Aug 2026 22:29:07 +0000
Message-ID: <549280.c5185325684@nixpkgs.nixlore.dev>
In-Reply-To: <549280@nixpkgs.nixlore.dev>
References: <549280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549280#issuecomment-5185325684
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the detailed report!

> `x2t` loads the generated font selection from **its own directory**.

We've seen this with `DoctRenderer.config` as well. I think it's very ugly, and initially I had solved this by moving it to `etc` and teaching `x2t` to find it there, but in the end I decided to stop going against the grain of upstream and put `DoctRenderer.config` into `bin`.

> Converting the same docx to PDF, varying only where that file is / what `m_sFontDir` says:
> configuration 	result
> stock package, `m_sFontDir` = `/usr/share/fonts` (the shipped default) 	❌ fails
> stock package, `m_sFontDir` = `$out/fonts` (the `--output-web` font files) 	❌ fails
> stock package, `m_sFontDir` = `$out/converter` (the dir holding the selection) 	✅ 109103-byte PDF
> **`font_selection.bin` copied next to `x2t`, `m_sFontDir` left at the nonexistent `/usr/share/fonts`** 	✅ 109103-byte PDF
> 
> That last row is the important one: with the file in the directory upstream puts it in, PDF export works and `fontDir` is irrelevant — matching upstream, where `/usr/share/fonts` is merely the _input_ font directory for `allfontsgen`, not where `x2t` looks at runtime. Copying `AllFonts.js` alongside it makes no difference (`DoctRenderer.config` already references it by absolute path), so `font_selection.bin` is the whole story.

On the one hand setting `m_sFontDir` to `$out/converter` (or perhaps we could put it under `$out/share` or something?) seems neat, since it avoids the weird behavior of looking in 'the directory that has x2t' and _not_ looking in `/usr/share/fonts` seems to fit the declarative nature of nix well. On the other hand, we're _already_ relying on 'the directory that has x2t' for `DoctRenderer.config`, and `/usr/share/fonts` will be empty in the sandbox. There's something to be said for aliging with upstream. I think all things considered it would be OK to put the file in `bin`.

> Until that lands, `fontDir` can be pointed at the directory that does hold the selection, exploiting `x2t`'s fallback lookup. `converter.js` passes the value through as `m_sFontDir`:
> 
> const cfgFontDir = config.get('FileConverter.converter.fontDir');              // :66
>   const tenFontDir = ctx.getCfg('FileConverter.converter.fontDir', cfgFontDir); // :206
>     this.fontDir = path.resolve(tenFontDir);                                    // :208
>   xml += this.serializeXmlProp('m_sFontDir', this.fontDir);                     // :245
> 
> Out of tree, appended to the docservice's `ExecStartPre` — the module regenerates the config on every start, so it must re-run each time:
> 
> systemd.services.onlyoffice-docservice.serviceConfig.ExecStartPre = lib.mkAfter [
>   (pkgs.writeShellScript "onlyoffice-fontdir-fixup" ''
>     ${pkgs.jq}/bin/jq '
>       .FileConverter.converter.fontDir
>         = "${config.services.onlyoffice.package.x2t-with-fonts-and-themes}/converter"
>     ' /run/onlyoffice/config/production-linux.json \
>       | ${pkgs.moreutils}/bin/sponge /run/onlyoffice/config/production-linux.json
>   '')
> ];
> 
> It must be patched in `production-linux.json` rather than `default.json`: `NODE_ENV=production-linux`, so that file takes precedence under node-config. (The module already patches `x2tPath` into that file at `nixos/modules/services/web-apps/onlyoffice.nix:344`.).

Indeed setting the `fontDir` option in the nixos module (where it already sets x2tPath) would be another option, but let's follow upstream instead.

> `nixos/tests/onlyoffice.nix` only waits for the units and curls `/healthcheck`; it never performs a conversion, which is why this passes CI. A regression test that converts a document to PDF and asserts a non-empty output would catch it — happy to add one to a PR if that's wanted.

I don't think we should add a new NixOS test - CI is overloaded enough as it is. I could see extending the existing NixOS test to add a conversion, or adding a 'regular' test to the documentserver-onlyoffice package. I'd appreciate a PR in that direction, your choice which path to take.

> This looks closely related to [#385236](https://github.com/NixOS/nixpkgs/issues/385236) (_"onlyoffice-documentserver: cannot print or create PDF"_, same user-visible symptom, same SIGSEGV-on-PDF signature), which was closed as fixed by [#338794](https://github.com/NixOS/nixpkgs/pull/338794)

Note that that issue was closed due to lack of activity, not as verified-fixed - so it seems plausible that it's been like that all along (of course #338794 did fix a bunch of other scenario's).

Would you be interested in PR'ing a fix and test?
