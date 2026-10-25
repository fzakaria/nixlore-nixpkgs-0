From: "equaeghe" <equaeghe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: eid-mw: Belgian eID Firefox extension can't find/configure the PKCS#11 module (manifests not on a searched path)
Date: Sun, 25 Oct 2026 10:36:12 +0000
Message-ID: <578743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578743
X-GitHub-Login: equaeghe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

I use various Belgian government services via Firefox, logging in with my eID using eid-mw and the Firefox addon. On NixOS, after installing Firefox and eid-mw, it does not work out of the box. That is essentially the bug this is about.

I realize that this is a known issue and various approaches to dealing with it are floating around on the internet. I did not use the one mentioned on [the package's NixOS search page](https://search.nixos.org/packages?channel=26.05&query=eid-mw#show=eid-mw), but added a policy to Firefox (I do not recall why exactly):
```
  programs.firefox = {
    enable = true;
    …
    policies = {
      SecurityDevices."Belgium eID" = "${pkgs.eid-mw}/lib/pkcs11/beidpkcs11.so";
    };
  };
```
Then it worked, but I did get a warning on Firefox startup from the addon that the middleware was not installed. That was the triggering ‘bug’ for this report.

After some investigation together with claude.ai, I found that the files installed by eid-mw normally used by Firefox and the addon to create the SecurityDevice without extra configuration are not in its search path on NixOS and contain a path that is just a filename, which can't be found on NixOS. Namely, it pertains to
```
$ ls $(nix-build '<nixpkgs>' -A eid-mw --no-out-link)/lib/mozilla/pkcs11-modules/
 beidpkcs11.json   beidpkcs11_alt.json

$ cat $(nix-build '<nixpkgs>' -A eid-mw --no-out-link)/lib/mozilla/pkcs11-modules/beidpkcs11.json
{
  "name": "beidpkcs11",
  "description": "Belgium eID PKCS#11 module",
  "path": "libbeidpkcs11.so.0",
  "type": "pkcs11",
  "allowed_extensions": ["belgiumeid@eid.belgium.be"]
}
```
This led me to install a user-specific version of this file in which the actual NixOS path is used:
```
  home.file.".mozilla/pkcs11-modules/beidpkcs11.json".text = builtins.toJSON {
    name = "beidpkcs11";
    description = "Belgium eID PKCS#11 module";
    path = "${pkgs.eid-mw}/lib/pkcs11/beidpkcs11.so";
    type = "pkcs11";
    allowed_extensions = [ "belgiumeid@eid.belgium.be" ];
  };
```
After removing the `SecurityDevices."Belgium eID"` policy and the already created security device, and restarting Firefox, there were no more warnings, the proper security device was installed, and logging in with my eID worked.

So that means that if the eid-mw package can be modified in such a way as to replace the `path` in those JSON-files with the actual one on NixOS (as I did), and if those JSON files can be put (linked) into a location where Firefox can find them, that eID with Firefox on NixOS would work just by installing both eid-mw, Firefox, and the addon. There would not be a need for extra config like what is suggested on the packages page or the solution I first used.

### Steps to reproduce

1. Install eid-mw (and card reader software as needed)
2. Install Firefox
3. Install Belgian eid addon
4. Using eID does not work out of the box

### Expected behaviour

4. Using eID on Firefox works out of the box

### Screenshots

Two startup warnings from the addon. The earlier one is the one I was mentioning. The more recent one happened when I had already applied my `home.files` fix, but did not yet remove the security device that had been installed earlier
https://github.com/user-attachments/assets/3c0011ef-16ec-43a7-b2bc-998bba614a72

Where to inspect and remove security devices in Firefox:
https://github.com/user-attachments/assets/f7a70539-e20b-40d9-b3cf-c9fd39922171

### Additional context

The file `beidpkcs11_alt.json` is used by the addon code only if it fails to find the middleware. In our NixOS context, the problem is actually that these JSON files are not found.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.57, NixOS, 26.05 (Yarara), 26.05.20261021.da6dc0e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/640irzgl08asrnjly4dspdbx8lz3cvqr-source`

### Notify maintainers

@bfortz @chvp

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
GitHub: https://github.com/NixOS/nixpkgs/issues/578743
