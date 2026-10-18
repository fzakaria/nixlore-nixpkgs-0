From: "jungfred" <jungfred@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/opencloud: add tika to use full-text search functionality.
Date: Sun, 18 Oct 2026 16:50:26 +0000
Message-ID: <575659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575659
X-GitHub-Login: jungfred
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

OpenCloud allows to use tika as [contenct extration method](https://docs.opencloud.eu/docs/dev/server/services/search/information#content-analysis--extraction) which is needed for full-text search.
As of now it's not possible to install or enable this with the nixos module and needs to be installed separately.

### Steps to reproduce

We can tell OpenCloud to use tika by setting both environmental variables:
`SEARCH_EXTRACTOR_TYPE`
`SEARCH_EXTRACTOR_TIKA_TIKA_URL`
Then install tika separately with `services.tika.enable`.
If OpenCloud was already installed before, its required to rebuild the search index for tika afterwards with:
`sudo OC_CONFIG_DIR=/etc/opencloud opencloud search index   --all-spaces --force-rescan --insecure`
All files are now indexed and full-text searchable.

### Expected behaviour

Would it make sense to install tika automatically with OpenCloud module?
Or perhaps provide an option like `services.opencloud.tika ` which installs tika and sets the needed environmental variables for opencloud? 
But then users would still have to manually rebuild the search index as described above to make use of it, or could this be automated too?

This is just an idea. 
Thank you for making OpenCloud available in NixOS :)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

[More environmental variables for search service](https://docs.opencloud.eu/docs/dev/server/services/search/environment-variables/)

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.55, NixOS, 26.11 (Zokor), 26.11pre1092090.55bfb4d7437b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/8c96ql1znv4jzp4hh0r0lsg73a5w44yl-nixos/nixos`

### Notify maintainers

@christoph-heiss @K900

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/575659
