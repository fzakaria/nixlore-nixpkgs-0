From: "colin-small" <colin-small@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PACKAGENAME: COSMIC Desktop 1.12.0 has issues after updating from 1.11.0
Date: Thu, 10 Dec 2026 17:03:08 +0000
Message-ID: <600424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600424
X-GitHub-Login: colin-small
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

After updating to Cosmic 1.12.0 from 1.11.0, the wallpapers do not work normally and is blank by default for some reason. Even after setting it, I have to exit and login again to see the wallpaper apply.

Also, the new themes are not there for 1.12.0 and appear to be missing in settings.

### Steps to reproduce

I upgraded on two machines with the same results.

### Minimal reproducer
```nix
inputs = {
    # Unstable channel
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    # Daniel Tallon's packages (contains the plymouth theme)
    nix-packages.url = "github:DanielTallon/nix-packages";
  };

  outputs = { self, nixpkgs, ... }@inputs: {
    nixosConfigurations = {
      # Matches your host: nixos-btw
      nixos = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; }; # Passes inputs to configuration.nix
        modules = [
          ./configuration.nix
        ];
      };
    };
  };
}
```
### Expected behaviour

The wallpapers work normally and apply etc.

The new Cosmic themes are available and working.

### Screenshots

https://github.com/user-attachments/assets/0c9d491f-1365-41dc-8dbd-d500143fe530

https://github.com/user-attachments/assets/68dba579-121d-4fa6-84de-3bb8ace543e0

https://github.com/user-attachments/assets/684a949b-0174-4e9f-858f-0d30c3bf18f3

### Relevant log output
```console

```
### Additional context

I tried clearing out all cosmic related files in my home directory and running initial setup of cosmic clean and the results are the same, on both devices.

### System metadata

these 9 paths will be fetched (70.1 MiB download, 284.8 MiB unpacked):
  /nix/store/xp6bgs9fzbdy5xxqp6dfxnpv89rgald7-binutils-wrapper-2.46
  /nix/store/171f4icwmdmzyya46vkxyvy5h7grvy4j-expand-response-params
  /nix/store/rad3vm43l3zqnyzz9szga2gf0i09f2px-gcc-16.2.0
  /nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0
  /nix/store/95i4m8d2nsqw9wfc76m686kmjw0j56b6-gmp-6.3.0
  /nix/store/l667wjlysqd9lg108zp481611agsqv1d-isl-0.20
  /nix/store/mam74n87wi055ddy532ngp8qzs0bk3qp-libmpc-1.4.1
  /nix/store/kzjh509k8b4dsbkbn0hq50cmnafnv581-mpfr-4.2.2
  /nix/store/b3yx80389pp7i2f7qpl0yiqgxhj8saj3-stdenv-linux
copying path '/nix/store/171f4icwmdmzyya46vkxyvy5h7grvy4j-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/95i4m8d2nsqw9wfc76m686kmjw0j56b6-gmp-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/xp6bgs9fzbdy5xxqp6dfxnpv89rgald7-binutils-wrapper-2.46' from 'https://cache.nixos.org'...
copying path '/nix/store/l667wjlysqd9lg108zp481611agsqv1d-isl-0.20' from 'https://cache.nixos.org'...
copying path '/nix/store/kzjh509k8b4dsbkbn0hq50cmnafnv581-mpfr-4.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/mam74n87wi055ddy532ngp8qzs0bk3qp-libmpc-1.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/rad3vm43l3zqnyzz9szga2gf0i09f2px-gcc-16.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/b3yx80389pp7i2f7qpl0yiqgxhj8saj3-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.8, NixOS, 27.05 (Axolotl), 27.05.20261206.f13cc22`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/5nkhmqz763hkvibmrjbwfapcvva1zmcx-source`

### Notify maintainers

@alyssais @nyabinary @HeitorAugustoLN @Pandapip1 @a-kenji @drakon64 @thefossguy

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
GitHub: https://github.com/NixOS/nixpkgs/issues/600424
