From: "briancarbone" <briancarbone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tofu-ls: provider schemas can't be found for nested modules
Date: Tue, 28 Oct 2025 16:57:17 +0000
Message-ID: <456497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456497
X-GitHub-Login: briancarbone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

`tofu-ls` should be able to find provider schemas:

1. If the provider is installed in the root, and
2. If the provider is in the "top 100" packaged with tofu-ls.

`tofu-ls` will discover the schema if:
1. `opentofu` is installed with the provider configured,
2. `tofu init` is run in the root, symlinking the providers into the `.terraform` directory, and
3. The file to be edited is adjacent to the `.terraform` folder (also in the root).

For nested modules and in cases where the provider should _always_ be available but it is not installed (i.e. it is among the top 100 providers), `tofu-ls` fails to find the schema.

### Steps to reproduce

Install `tofu-ls` and `opentofu` with a provider in the top 100.

Test 1: Editing a single `.tf` file with the `required_providers` block set should produce completions, but it does not.

Run `tofu init` to establish the `.terraform` directory.

Test 2: Edit a `.tf` file in the root with providers set; completions should work.
Test 3: Edit a nested module's `.tf` file with providers set; completions will not work.

### Expected behaviour

`tofu-ls` should be able to find installed providers in nested modules or when they are in the top 100 bundled

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Additional information: https://github.com/opentofu/tofu-ls/issues/129

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.5, NixOS, 25.11 (Xantusia), 25.11.20251025.6a08e6b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source`

### Notify maintainers

@GaetanLepage 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456497
