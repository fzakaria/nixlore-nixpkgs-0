From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: google-cloud-sdk.withExtraComponents
Date: Tue, 02 Jun 2026 15:52:31 +0000
Message-ID: <527193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527193
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Try to build `google-cloud-sdk` with the `google-cloud-sdk.components.gke-gcloud-auth-plugin` extra component on `x86_64-linux`.

```bash
nix build --expr '
    let p = (builtins.getFlake
  "github:NixOS/nixpkgs/4df1b885d76a54e1aa1a318f8d16fd6005b6401f").legacyPackages.x86_64-linux;
    in p.google-cloud-sdk.withExtraComponents [ p.google-cloud-sdk.components.gke-gcloud-auth-plugin ]'
```


### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
bundled-python3-unix-linux-x86_64> searching for dependencies of .../bundledpythonunix/lib/python3.14/lib-dynload/_tkinter.cpython-314-x86_64-linux-gnu.so
bundled-python3-unix-linux-x86_64>     libtcl9.0.so -> not found!
bundled-python3-unix-linux-x86_64>     libtcl9tk9.0.so -> not found!
bundled-python3-unix-linux-x86_64> auto-patchelf: 3 dependencies could not be satisfied
bundled-python3-unix-linux-x86_64> error: auto-patchelf could not satisfy dependency $ORIGIN/../lib/libpython3.14.so.1.0 wanted by .../bundledpythonunix/lib/libpython3.so
bundled-python3-unix-linux-x86_64> error: auto-patchelf could not satisfy dependency libtcl9.0.so wanted by .../lib-dynload/_tkinter.cpython-314-x86_64-linux-gnu.so
bundled-python3-unix-linux-x86_64> error: auto-patchelf could not satisfy dependency libtcl9tk9.0.so wanted by .../lib-dynload/_tkinter.cpython-314-x86_64-linux-gnu.so
bundled-python3-unix-linux-x86_64> auto-patchelf failed to find all the required dependencies.
bundled-python3-unix-linux-x86_64> Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
error: builder for '/nix/store/…-bundled-python3-unix-linux-x86_64-3.14.5.drv' failed with exit code 1
```

### Additional context

On `x86_64-linux` it stopped working after #524872 ("Gcloud update"), which bumped the SDK 565.0.0 to 570.0.0.

```bash
# last good: master immediately before #524872 -> builds (google-cloud-sdk-565.0.0)
nix build --expr '
  let p = (builtins.getFlake "github:NixOS/nixpkgs/a5d3d84937df407f29c37a2a74d73182a5ca448f").legacyPackages.x86_64-linux;
  in p.google-cloud-sdk.withExtraComponents [ p.google-cloud-sdk.components.gke-gcloud-auth-plugin ]'

# #524872 merged -> fails 
nix build --expr '
  let p = (builtins.getFlake "github:NixOS/nixpkgs/b1ff66590cec3e635afa401ab00d1af429fb3e78").legacyPackages.x86_64-linux;
  in p.google-cloud-sdk.withExtraComponents [ p.google-cloud-sdk.components.gke-gcloud-auth-plugin ]'
```


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.05 (Yarara), 26.05.20260523.64c08a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/81sr43harc753claf8bzyv3mrnjzq652-source`

### Notify maintainers

@iAmMrinal0 @marcusramberg @pradyuman @stephenmw @zimbatm @ryan4yin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/527193
