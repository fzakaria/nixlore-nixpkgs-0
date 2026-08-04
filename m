From: "rzuasti" <rzuasti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?onlyoffice-documentserver:_all_conversions_to_PDF_fail_?= =?utf-8?q?=E2=80=94_font=5Fselection.bin_is_not_next_to_the_x2t_binary?=
Date: Tue, 04 Aug 2026 20:26:24 +0000
Message-ID: <549280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549280
X-GitHub-Login: rzuasti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

On a stock `services.onlyoffice.enable = true` deployment, **every conversion whose target format is PDF fails**. Conversions to all other formats succeed. User-visible effect: "Download as → PDF" and printing from the editor silently do nothing.

`x2t` loads the generated font selection from **its own directory**. Upstream's `documentserver-generate-allfonts.sh` writes it next to the binary, in `.../server/FileConverter/bin/`:
```sh
--selection=/var/www/onlyoffice/documentserver/server/FileConverter/bin/font_selection.bin
```
The nixpkgs build instead puts the binary in `$out/bin` and the selection in a **separate** `$out/converter` directory, so `x2t` never finds it:
```nix
# pkgs/by-name/on/onlyoffice-documentserver/package.nix:104-113
${x2t.components.allfontsgen}/bin/allfontsgen \
  --input=${x2t.components.core-fonts} \
  --allfonts-web=$out/web/AllFonts.js \
  --allfonts=$out/converter/AllFonts.js \
  --images=$out/images \
  --selection=$out/converter/font_selection.bin \   # <-- not next to $out/bin/x2t
  --output-web=$out/fonts \
  --use-system=true

mkdir -p $out/bin
cp ${x2t}/bin/x2t $out/bin
```
With no selection file, the sdkjs PDF renderer dereferences a null font list and aborts.

### Steps to reproduce

Driving `x2t` directly on a running deployment, as the `onlyoffice` user inside the service's own FHS sandbox, on `document-templates/sample/sample.docx` shipped with the package.

Note that `onlyoffice-wrapper` execs its argument via `bash`, so it takes a **script**, not an ELF — hence the wrapper script:
```console
$ cat /tmp/x2ttest/run.sh
x2t /tmp/x2ttest/params.xml; echo "x2t rc=$?"

$ systemd-run --wait --collect --pipe --uid=onlyoffice --gid=onlyoffice \
    --working-directory=/ --property=StateDirectory=onlyoffice \
    …/onlyoffice-wrapper/bin/onlyoffice-wrapper /tmp/x2ttest/run.sh
```
**Only PDF is affected** — target format is the only variable here:

| `m_nFormatTo` | source | result |
|---|---|---|
| `8193` (internal `.bin`, i.e. opening a document) | docx | ✅ 953945 bytes |
| `69` (odt) | docx | ✅ ok |
| `513` (pdf) | docx | ❌ `<error code="calculate"/>`, exit 80 |
| `513` (pdf) | xlsx | ❌ `<error code="open"/>` |
| `513` (pdf) | pptx | ❌ `<error code="calculate"/>` |

**It is the location of `font_selection.bin` that decides it.** Converting the same docx to PDF, varying only where that file is / what `m_sFontDir` says:

| configuration | result |
|---|---|
| stock package, `m_sFontDir` = `/usr/share/fonts` (the shipped default) | ❌ fails |
| stock package, `m_sFontDir` = `$out/fonts` (the `--output-web` font files) | ❌ fails |
| stock package, `m_sFontDir` = `$out/converter` (the dir holding the selection) | ✅ 109103-byte PDF |
| **`font_selection.bin` copied next to `x2t`, `m_sFontDir` left at the nonexistent `/usr/share/fonts`** | ✅ 109103-byte PDF |

That last row is the important one: with the file in the directory upstream puts it in, PDF export works and `fontDir` is irrelevant — matching upstream, where `/usr/share/fonts` is merely the *input* font directory for `allfontsgen`, not where `x2t` looks at runtime. Copying `AllFonts.js` alongside it makes no difference (`DoctRenderer.config` already references it by absolute path), so `font_selection.bin` is the whole story.

Failure output:
```
TypeError: Cannot read properties of null (reading 'length')
    at b.kwf (<anonymous>:17108:450)
    at b.lwf (<anonymous>:17109:41)
    at d.FE (<anonymous>:17115:273)
    at FE.mwf (<anonymous>:12515:114)
    at e.sfa (<anonymous>:12688:375)
    …
DoctRenderer:<result><error code="calculate" /></result>
x2t rc=80
```
The corresponding failures as they appear in the service journal during normal use — note `error:-80`, matching `x2t rc=80` above:
```
onlyoffice-wrapper[…]: [ERROR] … nodeJS - error spawnAsync Error: …/x2t-with-fonts-and-themes/bin/x2t \
    /tmp/ASC_CONVERT…/params.xml exited with signal: SIGSEGV
onlyoffice-wrapper[…]: [ERROR] … nodeJS - ExitCode (code=0;signal=SIGSEGV;error:-80)
```
`coredumpctl` shows matching `x2t` dumps (uid = the `onlyoffice` user) for each attempt.

### Expected behaviour

Conversion to PDF succeeds, i.e. "Download as → PDF" and printing work.

### Suggested fix

Emit the selection next to the binary, as upstream does — one line in `package.nix`:
```diff
-      --selection=$out/converter/font_selection.bin \
+      --selection=$out/bin/font_selection.bin \
```
(with `mkdir -p $out/bin` hoisted above the `allfontsgen` call). A symlink from `$out/bin/font_selection.bin` would do just as well if the `converter/` path is depended on elsewhere.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Until that lands, `fontDir` can be pointed at the directory that does hold the selection, exploiting `x2t`'s fallback lookup. `converter.js` passes the value through as `m_sFontDir`:
```js
const cfgFontDir = config.get('FileConverter.converter.fontDir');              // :66
  const tenFontDir = ctx.getCfg('FileConverter.converter.fontDir', cfgFontDir); // :206
    this.fontDir = path.resolve(tenFontDir);                                    // :208
  xml += this.serializeXmlProp('m_sFontDir', this.fontDir);                     // :245
```
Out of tree, appended to the docservice's `ExecStartPre` — the module regenerates the config on every start, so it must re-run each time:
```nix
systemd.services.onlyoffice-docservice.serviceConfig.ExecStartPre = lib.mkAfter [
  (pkgs.writeShellScript "onlyoffice-fontdir-fixup" ''
    ${pkgs.jq}/bin/jq '
      .FileConverter.converter.fontDir
        = "${config.services.onlyoffice.package.x2t-with-fonts-and-themes}/converter"
    ' /run/onlyoffice/config/production-linux.json \
      | ${pkgs.moreutils}/bin/sponge /run/onlyoffice/config/production-linux.json
  '')
];
```
It must be patched in `production-linux.json` rather than `default.json`: `NODE_ENV=production-linux`, so that file takes precedence under node-config. (The module already patches `x2tPath` into that file at `nixos/modules/services/web-apps/onlyoffice.nix:344`.).

`nixos/tests/onlyoffice.nix` only waits for the units and curls `/healthcheck`; it never performs a conversion, which is why this passes CI. A regression test that converts a document to PDF and asserts a non-empty output would catch it — happy to add one to a PR if that's wanted.

This looks closely related to #385236 (*"onlyoffice-documentserver: cannot print or create PDF"*, same user-visible symptom, same SIGSEGV-on-PDF signature), which was closed as fixed by #338794 (*x2t: init at 8.3.2*, merged 2025-04-04). That PR is what introduced the current `$out/converter/font_selection.bin` layout, so the bug may never have been fully closed — but I have not verified that historically and could be wrong about the connection. The behaviour above is reproduced on current unstable.

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.4, NixOS, 26.11 (Zokor), 26.11.20260723.e2587ca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
```
- `onlyoffice-documentserver` version: **9.3.1**
- nixpkgs rev: `567a49d1913ce81ac6e9582e3553dd90a955875f` (2026-06-16)

### Notify maintainers

@raboof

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
GitHub: https://github.com/NixOS/nixpkgs/issues/549280
