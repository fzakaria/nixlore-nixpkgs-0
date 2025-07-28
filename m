From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: switch-to-configuration: hangs while using pasta with rootless oci-container
Date: Mon, 28 Jul 2025 12:11:33 +0000
Message-ID: <429068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429068
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I configured a rootless oci-container with `pasta` network, while `nixos-rebuild`  performing switch it kept getting stuck:

```
building the system configuration...
warning: Git tree '/home/riro/Src/nixos' is dirty
copying 9 paths...
...
copying path '/nix/store/bs8zmk4b8gm909v5zj8xaxpjq1xj6rzg-nixos-system-eihort-25.11.20250716.6e98748' to 'ssh://root@eihort.local'...
Installing Lanzaboote to "/efi"...
Collecting garbage...
Successfully installed Lanzaboote.
stopping the following units: podman-misskey.service, vaultix-activate.service
activating the configuration...
Moving mount
Mounting beneath top mount
reloading user units for elen...
reloading user units for misskey...
reloading user units for root...
restarting sysinit-reactivation.target
starting the following units: podman-misskey.service, vaultix-activate.service
```

```
Jul 28 19:56:46 eihort systemd[1]: Starting [systemd-run] /nix/store/bs8zmk4b8gm909v5zj8xaxpjq1xj6rzg-nixos-system-eihort-25.11.20250716.6e98748/bin/switch-to-configuration switch...
Jul 28 19:56:46 eihort systemd[1]: Started [systemd-run] /nix/store/bs8zmk4b8gm909v5zj8xaxpjq1xj6rzg-nixos-system-eihort-25.11.20250716.6e98748/bin/switch-to-configuration switch.
Jul 28 19:56:48 eihort nixos[3808008]: switching to system configuration /nix/store/bs8zmk4b8gm909v5zj8xaxpjq1xj6rzg-nixos-system-eihort-25.11.20250716.6e98748
(no more logs)
```

### Steps to reproduce

The module caused this: https://github.com/oluceps/nixos-config/blob/0238b0d9d10bd3a7323436ceff9d069df76dd901/repack/misskey.nix

while making change:
```diff
--- a/repack/misskey.nix
+++ b/repack/misskey.nix
@@ -55,8 +55,7 @@ reIf {
         "3012:3012"
       ];
       networks = [
-        "pasta:-T,5432,-T,6379,-T,7700,-T,443"
-        # "host"
+        "host"
       ];
       # extraOptions = [ "--add-host=s3.nyaw.xyz:127.0.0.1" ];
       podman = {
-- 
```

The `nixos-rebuild-switch-to-configuration.service` no longer gets stuck. So i guess `pasta` may be related.


### Expected behaviour

nixos-rebuild switch no hangs

### Screenshots

_No response_

### Relevant log output

```console
Jul 28 19:56:46 eihort systemd[1]: Starting [systemd-run] /nix/store/bs8zmk4b8gm909v5zj8xaxpjq1xj6rzg-nixos-system-eihort-25.11.20250716.6e98748/bin/switch-to-configuration switch...
Jul 28 19:56:46 eihort systemd[1]: Started [systemd-run] /nix/store/bs8zmk4b8gm909v5zj8xaxpjq1xj6rzg-nixos-system-eihort-25.11.20250716.6e98748/bin/switch-to-configuration switch.
Jul 28 19:56:48 eihort nixos[3808008]: switching to system configuration /nix/store/bs8zmk4b8gm909v5zj8xaxpjq1xj6rzg-nixos-system-eihort-25.11.20250716.6e98748
```

### Additional context

_No response_

### System metadata

> nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.6, NixOS, 25.11 (Xantusia), 25.11.20250716.6e98748`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/3abvz230bn897gbja4y653jx152m9fqw-source`

### Notify maintainers

@jmbaur @Ma27 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/429068
