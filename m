From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tor: `settings.SOCKSPort = []` ignored without `client.enable = true`
Date: Mon, 22 Sep 2025 22:50:52 +0000
Message-ID: <445350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445350
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

`master`:`e35a067719a5a78ccc1c06b2aa10ac54c53a1d9d`

### Describe the bug

`services.tor.settings.SOCKSPort`, and probably others, be not respected because of `services.tor.settings = lib.mkMerge [...]` portion that sets it to `[ 0 ]` via `(lib.mkIf (!cfg.client.enable) {...}`

Additionally setting `cfg.client.enable` will append `client.socksListenAddress` default value, which prevents service from starting when `services.tor.settings.SOCKSPort` includes `addr`/`port` that matches default value.

### Steps to reproduce

Here be a set of configs I wanna set
```nix
{
  services.tor =
    let
      addresses = [
        "127.0.0.1"
        "192.168.4.19"
      ];
    in
    {
      enable = true;

      settings.SOCKSPort = builtins.map (addr: {
        inherit addr;
        port = 9050;
        flags = [
          "IsolateClientAddr"
          "IsolateClientProtocol"
          "IsolateDestAddr"
          "IsolateDestPort"
        ];
      }) addresses;
    };
}
```
...  But this results in;

> `/nix/store/<hash>-torrc` (snippet)
```
SOCKSPort 0
```
And adding `services.tor.client.enable = true`, ex;
```nix
{
  services.tor =
    let
      addresses = [
        "127.0.0.1"
        "192.168.4.19"
      ];
    in
    {
      enable = true;

      client.enable = true;
      settings.SOCKSPort = builtins.map (addr: {
        inherit addr;
        port = 9050;
        flags = [
          "IsolateClientAddr"
          "IsolateClientProtocol"
          "IsolateDestAddr"
          "IsolateDestPort"
        ];
      }) addresses;
    };
}
```
...  totally breaks things;

> `/nix/store/<hash>-torrc` (snippet)
```
SOCKSPort 192.168.4.19:9050 IsolateClientAddr IsolateClientProtocol IsolateDestAddr IsolateDestPort
SOCKSPort 127.0.0.1:9050 IsolateClientAddr IsolateClientProtocol IsolateDestAddr IsolateDestPort
SOCKSPort 127.0.0.1:9050 IsolateDestAddr
```
Commenting/removing the following makes things work as expected;
```diff
diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
index 3d5c817532e5..edaeb296b8e6 100644
--- a/nixos/modules/services/security/tor.nix
+++ b/nixos/modules/services/security/tor.nix
@@ -1266,11 +1266,6 @@ in
         ORPort = lib.mkForce [ ];
         PublishServerDescriptor = lib.mkForce false;
       })
-      (lib.mkIf (!cfg.client.enable) {
-        # Make sure application connections via SOCKS are disabled
-        # when services.tor.client.enable is false
-        SOCKSPort = lib.mkForce [ 0 ];
-      })
       (lib.mkIf cfg.client.enable (
         {
           SOCKSPort = [ cfg.client.socksListenAddress ];
```
...  and as the `imports` list has `lib.mkRemovedOptionModule` stating `"Use services.tor.settings.SOCKSPort instead."` I believe this to be a bug.

### Expected behaviour

I want following warning to result in configs being respected

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

I considered modifying the branch when `cfg.client.enable` is `true`;
```nix
      (lib.mkIf cfg.client.enable (
        {
          SOCKSPort = [ cfg.client.socksListenAddress ];
        }
```
...  but figured it ain't worth the time as the `client` name-space is slated for removal :shrug:

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.7, NixOS, 25.11 (Xantusia), 25.11.20250915.0d7c158`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05, nixos-hardware"`
 - nixpkgs: `/nix/store/hqgp14lgbpi50x2d4hx8bnw96r7gvy98-source`

### Notify maintainers

CC: @thoughtpolice @joachifm @prusnak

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
GitHub: https://github.com/NixOS/nixpkgs/issues/445350
