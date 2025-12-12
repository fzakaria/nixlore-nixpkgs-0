From: "MOIS3Y" <MOIS3Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Packages.wagtail-localize: missing static files
Date: Fri, 12 Dec 2025 13:03:55 +0000
Message-ID: <470142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470142
X-GitHub-Login: MOIS3Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The `python313Packages.wagtail-localize` package (version 1.12.2) is built from a GitHub source (`fetchFromGitHub`) instead of PyPI. This causes the package to be missing critical static files (primarily JavaScript files), as these files are only included in the PyPI distribution after a manual build step (I guess).

Without these static files, the Wagtail admin interface for translation content editing is broken. The package installs successfully and its Python modules are importable, but the UI elements for editing localized content do not appear. The issue manifests as a 404 error for `/static/wagtail_localize/js/wagtail-localize.js` in the browser console.

### Steps to reproduce

1. Install `python313Packages.wagtail-localize` from nixpkgs.
2. Configure Wagtail with `wagtail_localize` as per the official documentation.
3. Access the Wagtail admin and attempt to edit or create translated content.
4. Observe that the translation fields are missing in the admin interface.
5. Check the browser's developer console; a 404 error for `wagtail-localize.js` will be logged.

### Expected behaviour

The `wagtail-localize` package should include all necessary static files (JavaScript) for the Wagtail admin interface to function correctly, enabling translation content editing.

### Screenshots

- from `nixpkgs` with `fetchFromGithub`
https://github.com/user-attachments/assets/6cad78e9-9a09-4695-bf09-8b2ed0f0643e

- from `.venv` with `uv` or overlay with `fetchPypi`
https://github.com/user-attachments/assets/fd56cdf1-b587-43cd-b868-873ae2da253e

### Relevant log output
```console
Browser console:

GET /static/wagtail_localize/js/wagtail-localize.js?v=573d60eb 404 (Not Found)


Comparison of package contents:

From nixpkgs (broken):

/nix/store/.../site-packages/wagtail_localize/static/
├── .gitignore
(no JS files)


From PyPI (working):

site-packages/wagtail_localize/static/wagtail_localize/js/
├── wagtail-localize.js
└── wagtail-localize-component-form.js
```
### Additional context

The root cause is that the package is fetched from GitHub (`fetchFromGitHub`) instead of PyPI (`fetchPypi`). The PyPI distribution includes pre-built static assets, while the GitHub source does not. This issue is similar to a previous problem with the main `wagtail` package #463463, which was also resolved by switching to `fetchPypi`.

A working overlay that fixes the issue by switching to `fetchPypi`:
```nix
final: prev: {
  python3 = prev.python3.override {
    packageOverrides = python-final: python-prev: {
      wagtail-localize = python-prev.wagtail-localize.overridePythonAttrs (oldAttrs: {
        src = prev.fetchPypi {
          pname = "wagtail_localize";
          version = "1.12.2";
          hash = "sha256-ogBnk1ca410xGPCR8lxQcutQGjCRGxfZj60CgWK2OQI=";
        };
        doCheck = false;
      });
    };
  };
}
```
The package in its current state is effectively unusable for its intended purpose, making this a critical packaging bug.

### System metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 26.05 (Yarara), 26.05.20251127.2fad6ea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/fqyqwsw82v7jr6ncgrrg7cama5sl577r-source`
```
### Notify maintainers

@sephii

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
GitHub: https://github.com/NixOS/nixpkgs/issues/470142
