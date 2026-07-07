From: "repinek" <repinek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: detect-it-easy: Fails to load signatures, cannot load database
Date: Tue, 07 Jul 2026 12:43:22 +0000
Message-ID: <539259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539259
X-GitHub-Login: repinek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The `detect-it-easy` package fails to load its signature databases because the wrong paths are being provided.

As a result, scanning using `DiE`, `PEiD`, and `Yara rules` does not work out of the box.

In the Options -> Scan you will see
```
$data/db
$data/db_extra
$data/db_custom
$data/peid
$data/yara
```
But DiE can't convert `$data` into a real path

### Steps to reproduce

1. Install `detect-it-easy` package
2. Run it from terminal or `.desktop` file
3. Scan any file
4. Only `NFD` scan works
5. Additionally, you can click the `Log(1)` button and see logs
6. Additionally, you can click the `Options` button -> `Scan` section and check the paths to databases

### Expected behaviour

All scans should be worked out of box and `$data` should be converted to actual `/lib/die` path (e.g. `/etc/profiles/per-user/$USER/lib/die`?)

### Screenshots

https://github.com/user-attachments/assets/dcc96ae2-8b31-47cf-a924-a109c2d59567

### Relevant log output
```console
Cannot load database: $data/db
```
### Additional context

pkg is patching `XOptions/xoptions.cpp::getApplicationDataPath()` here: https://github.com/NixOS/nixpkgs/blob/d407951447dcd00442e97087bf374aad70c04cea/pkgs/by-name/de/detect-it-easy/package.nix#L26-L40

Original Code: https://github.com/horsicq/XOptions/blob/94a6808b12beb275b1b523d08313e98d19dc609d/xoptions.cpp#L2149

Patched:
```cpp
QString XOptions::getApplicationDataPath()
{
#if defined(Q_OS_LINUX)
    return qApp->applicationDirPath() + "/../lib/die";
#endif
    QString sResult;
    bool bResult = false;

    QString sApplicationDirPath = qApp->applicationDirPath();
    QString sApplicationName = qApp->applicationName();

    if (!bResult) {
      ...
```GUESS
Maybe look into `XOptions/xoptions.cpp/convertPathName()`
It probably can't find anything and returns raw `$data`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.2, NixOS, 26.11 (Zokor), 26.11.20260702.6517942`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/krf6zlicwz8ssxd7vpqwrbkfgq0ia21c-source`

### Notify maintainers

@hexadecimalDinosaur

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
GitHub: https://github.com/NixOS/nixpkgs/issues/539259
