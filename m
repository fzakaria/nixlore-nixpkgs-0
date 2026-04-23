From: "reedkrantz" <reedkrantz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gokapi: E2E encryption stuck at generating
Date: Thu, 23 Apr 2026 19:23:33 +0000
Message-ID: <512879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512879
X-GitHub-Login: reedkrantz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

This is similar to the upstream issue https://github.com/Forceu/Gokapi/issues/229 where after login in on an instance with the encryption mode set to level 3 (e2e encryption), the site tries to generate an encryption key and gets stuck soft locking your user. The browser console complains about a missing js file which seems to not be compiled in. This issue is fixed upstream and the missing files is a packaging bug not an upstream problem.

### Steps to reproduce

To reproduce run gokapi using the latest nixos-unstable at the time of writing. Note that this will create `config` and `data` directories in your working directory.
``` bash
nix run github:nixos/nixpkgs/b12141ef619e0a9c1c84dc8c684040326f27cdcc#gokapi
```
Then go through the setup in your browser with all the defaults except using Level 3 Encryption Level. After you are done just login and watch the E2E encryption generator hang.

### Expected behaviour

Like it does with the docker container, you should see a base64 string that you can download instead of `Generating.......`.

I was able to get the expected behavior when using the module by overriding the package like so
``` nix
      # use nixos-unstable to avoid vulnerability errors
      package = pkgs.gokapi.overrideAttrs (oldAttrs: {
        preBuild = ''
          # Some steps expect GOROOT to be set.
          export GOROOT="$(go env GOROOT)"
          # Go generate runs from this working dir upstream
          cd ./cmd/gokapi/
          go run ../../build/go-generate/updateVersionNumbers.go
          # Tries to download "golang.org/x/exp/slices", and fails
          go run ../../build/go-generate/updateProtectedUrls.go # I uncommented this line
          go run ../../build/go-generate/buildWasm.go
          go run ../../build/go-generate/copyStaticFiles.go
          # Attempts to download program to minify content, and fails
          go run ../../build/go-generate/minifyStaticContent.go # I uncommented this line
          go run ../../build/go-generate/updateApiRouting.go
          cd ../..
        '';
      });
```
But the lines that I uncommented have comments that say they will make the build fail, but they don't.

### Screenshots

https://github.com/user-attachments/assets/9875d061-f557-4867-ba53-b5cde114e6b1

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.81, NixOS, 25.11 (Xantusia), 25.11.20260415.1766437`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/654mkmajc9fi15jiidxwidicjk0c6id4-source`

### Notify maintainers

@delliottxyz

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512879
