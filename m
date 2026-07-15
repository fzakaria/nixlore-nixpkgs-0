From: "LucStk" <LucStk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Melos : Error: Could not find your work
Date: Wed, 15 Jul 2026 10:36:54 +0000
Message-ID: <542188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542188
X-GitHub-Login: LucStk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The `melos` package from `nixpkgs` appears to be unusable.

Every command, including `melos --version` and `melos --help`, fails with:

```
---------------------------------------------------------
| You are running a local development version of melos. |
---------------------------------------------------------

Error: Could not find your work
```

Because of this, `melos bootstrap` and all other commands are unusable.

The same version of Melos installed via `dart pub global activate melos` works correctly on the same machine.


### Steps to reproduce


```bash
nix develop

melos --version
```

Result:

```
---------------------------------------------------------
| You are running a local development version of melos. |
---------------------------------------------------------

Error: Could not find your work
```

The same happens with:

```bash
melos --help
melos bootstrap
```

### Expected behaviour

`melos --version` should simply print something like:

```
8.2.2
```

or

```
Melos 8.2.x
```

without attempting to discover a workspace.


### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context


Installing Melos directly from pub.dev works correctly:

```bash
dart pub global activate melos
~/.pub-cache/bin/melos --version
```

outputs:

```
8.2.2
```

while the nixpkgs package still fails.

`which melos` points to:

```
/nix/store/...-melos-8.2.0/bin/melos
```

Looking at the derivation, I noticed that nixpkgs patches `packages/melos/lib/src/common/utils.dart` before compilation:

```bash
substituteInPlace packages/melos/lib/src/common/utils.dart \
  --replace-fail "final melosPackageFileUri = await Isolate.resolvePackageUri(melosPackageUri);" "return \"$out\";"

substituteInPlace packages/melos/lib/src/common/utils.dart \
  --replace-fail "return p.normalize('\${melosPackageFileUri!.toFilePath()}/../..');" " "
```

I don't know whether this patch is related to the issue, but the official pub.dev binary does not exhibit this behavior.

If needed, I can provide my flake and a minimal reproduction.

### System metadata

🚀 Environnement Flutter (mkShell) chargé avec direnv.
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11.20260705.d407951`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/ifpab9hxqmk2biwy594da8ipxzsp3y4s-source`


### Notify maintainers

@hatch01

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
GitHub: https://github.com/NixOS/nixpkgs/issues/542188
