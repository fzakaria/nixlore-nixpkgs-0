From: "craigfurman" <craigfurman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/virtualisation/azure-image: disk images apparently corrupted by additionalSpace
Date: Tue, 05 May 2026 13:12:59 +0000
Message-ID: <516860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516860
X-GitHub-Login: craigfurman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Azure image files created from configs with no virtualisation customisation cannot be used to instantiate Azure disk images, instead resulting in the error: "The specified cookie value in VHD footer indicates that disk... is not a supported VHD.". Full error text in repro steps.

### Steps to reproduce

In any nixos configuration that can be used to build azure images, with no further customisations:

```
  imports = [
    "${modulesPath}/virtualisation/azure-common.nix"
    "${modulesPath}/virtualisation/azure-image.nix"
  ];
```

Run `nix build .#nixosConfigurations.$CONFIG.config.system.build.azureImage`, and upload the resultant vhd file to Azure blobstore.

After trying to create a disk image based off this blob, we saw the error: "InvalidParameter: The specified cookie value in VHD footer indicates that disk '$IMAGE_NAME.vhd' with blob https://$STORAGE_ACCOUNT.blob.core.windows.net:8443/$CONTAINER/$IMAGE_NAME.vhd is not a supported VHD. Disk is expected to have cookie value 'conectix'."

### Expected behaviour

I would expect to be able to create a valid VHD for use in Azure when no virtualisation customisations are introduced.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

We suspect that the image file growth introduced in https://github.com/NixOS/nixpkgs/pull/485252 might be corrupting fixed-size VHDs, since the footer is no longer at the end of the file.

We tried to work around this by specifying `virtualisation.azureImage.additionalSpace = "0M";`, but this caused the derivation to fail to build, because `growpart` exits with 1 when it cannot grow the partition. Its man page says that this is the only scenario that causes an exit code of 1, and that it exits with 2 if it encounters an error. Arguably, the growpart invocation in the azure-image postVM should tolerate exit code 1 under these circumstances.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.9, NixOS, 26.05 (Yarara), 26.05.20260409.b018897`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/arq58axjjlc4m319r5axw64qflmci8vs-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/516860
