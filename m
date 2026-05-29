From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencloud: collaboration server wopi timeout
Date: Fri, 29 May 2026 19:22:59 +0000
Message-ID: <525684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525684
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When I upgraded to OpenCloud 7.0.0 the integration with Collabora Online broke. When I open a document in the browser, it opens a window with Collabora inside it, which loads for a while, then fails with a popup that says "Unauthorized WOPI host". The journals for coolwsd (Collabora) however mention a timeout when getting file info from the WOPI endpoints of OpenCloud.

### Steps to reproduce

1. Integrate OpenCloud with Collabora using the following env vars for OpenCloud:
```
OC_ADD_RUN_SERVICES = "collaboration";
COLLABORATION_APP_PRODUCT = "Collabora";
COLLABORATION_APP_ADDR = "https://office.mydomain.com";
COLLABORATION_WOPI_SRC = "https://cloud.mydomain.com";
```
2. Add the Collabora subdomain to your OpenCloud CSP:
```nix
services.opencloud.settings.csp.directives = {
...
frame-src = [ ... "https://office.mydomain.com" ];
img-src = [ ... "https://office.mydomain.com" ];
};
```
3. Set the WOPI keys and host in Collabora with something similar:
```nix
services.collabora-online = {
  enable = true;
  # Collabora needs an SSH key pair INSIDE the package directories. So manually
  # generate them in the build process. See:
  # https://github.com/NixOS/nixpkgs/issues/459596
  package = pkgs.collabora-online.overrideAttrs (old: {
    postInstall = old.postInstall + ''
      ${lib.getExe' pkgs.openssh "ssh-keygen"} -t rsa -N "" -m PEM -f $out/etc/coolwsd/proof_key
    '';
  });
  settings = {
    storage.wopi.host = with constants.domain; "https://cloud.mydomain.com";
  };
};
```
4. Open your OpenCloud instance in the browser and try to open a doc file (e.g. spreadsheet).
5. Wait for it to load and then fail.

### Expected behaviour

The document should load for editing in Collabora.

### Screenshots

https://github.com/user-attachments/assets/3b993ad2-1998-4eb5-b63f-b1d31c71c769

### Relevant log output
```console
May 29 21:06:28 collabora coolwsd[432]: wsd-00432-00447 2026-05-29 21:06:28.618638 +0200 [ websrv_poll ] WRN  #29: CheckTimeout: Timeout while requesting [GET cloud.mydomain.com/wopi/files/b4b30e2021e9b732de123a07f36389c46310782207357b7f0fc2fa7db273c26f?access_token=<redacted>&access_token_ttl=0] after 38395ms| net/HttpRequest.hpp:2033
May 29 21:06:28 collabora coolwsd[432]: wsd-00432-00447 2026-05-29 21:06:28.618697 +0200 [ websrv_poll ] ERR  #29: WOPI::CheckFileInfo returned0 (Unknown)  for URI [https://cloud.rharish.dev/wopi/files/b4b30e2021e9b732de123a07f36389c46310782207357b7f0fc2fa7db273c26f?access_token=<redacted>&access_token_ttl=0]. Headers:         Body: []| wsd/wopi/CheckFileInfo.cpp:103
May 29 21:06:28 collabora coolwsd[432]: wsd-00432-00447 2026-05-29 21:06:28.618704 +0200 [ websrv_poll ] ERR  #29: Failed or timed-out CheckFileInfo [https://cloud.rharish.dev/wopi/files/b4b30e2021e9b732de123a07f36389c46310782207357b7f0fc2fa7db273c26f?access_token=<redacted>&access_token_ttl=0]| wsd/wopi/CheckFileInfo.cpp:117
```
### Additional context

I'm running OpenCloud and Collabora in two separate NixOS containers (systemd-nspawn). Full configs here: https://github.com/rharish101/nix-configs/tree/main/modules/containers

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.05 (Yarara), 26.05.20260523.64c08a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/81sr43harc753claf8bzyv3mrnjzq652-source`

### Notify maintainers

@christoph-heiss @K900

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
GitHub: https://github.com/NixOS/nixpkgs/issues/525684
