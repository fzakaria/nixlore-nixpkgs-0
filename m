From: "parthiv-krishna" <parthiv-krishna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/librechat: Cannot use uploaded images/files
Date: Tue, 17 Feb 2026 04:33:28 +0000
Message-ID: <491279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491279
X-GitHub-Login: parthiv-krishna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

After uploading an image/file to librechat as part of the prompt and submitting, I get `Something went wrong. Here's the specific error message we encountered: An error occurred while processing your request. Please contact the Admin.`.

From the logs, it appears that librechat is attempting to load the file from the nix store, rather than from `cfg.dataDir`.

### Steps to reproduce

1. Upload image via chat box attachment feature
2. Write a prompt
3. Submit the query

### Expected behaviour

The image should be provided to the model with no errors

### Screenshots

https://github.com/user-attachments/assets/bbc17649-9c70-4796-8042-d5e676dc1f3f

https://github.com/user-attachments/assets/a608913f-843d-4406-b1d1-de44ff6c8262

### Relevant log output
```console
Feb 17 04:26:42 midnight librechat-start[1229457]: 2026-02-17 04:26:42 error: [handleAbortError] AI response error; aborting request: ENOENT: no such file or directory, open '/nix/store/xfc0cls8lssvbhpnpglcxgis63cgbxn1-librechat-0.8.0/lib/node_modules/LibreChat/client/public/images/6993e6ec6e231dec51fe6ba1/7a38b372-178c-4d1c-bc9a-293951f4f935__NixOS.png'
```
### Additional context

I believe I have a fix for this and will submit a PR after testing.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.69, NixOS, 26.05 (Yarara), 26.05.20260208.d6c7193`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/gnf2ayqhb31qvgh1s9mg3aqaj9378cg7-source`

### Notify maintainers

@gepbird @niklaskorz  @rrvsh

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/491279
