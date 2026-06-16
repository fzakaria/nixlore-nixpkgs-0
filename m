From: "pltrz" <pltrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mepo: not downloading new map tiles unless forced to run on a single CPU
Date: Tue, 16 Jun 2026 16:46:04 +0000
Message-ID: <532376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532376
X-GitHub-Login: pltrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Unstable (26.11)

### Describe the bug

`mepo` is an OpenStreetMap client. By default, it downloads map tiles as they become visible on the map view, by adding those tiles to the download queue, and then downloading them. It is working, but on NixOS, it seems to have a bug where it is adding new tiles to the queue, but doesn't download them. I found out that running the program, limited to one CPU such as with `taskset -c 0 mepo`, it works correctly.

### Steps to reproduce

Install `mepo` via `programs.mepo.enable = true;`.
Run the program via `mepo` from the command line.
Test the program. Pan to new areas of the map, and see how they don't show map tiles, instead showing the "Queued" placeholder. Also notice how in the bottom, the "Q" for queue increases, but the "D" for downloads stays at 0.

### Expected behaviour

Map tiles get downloaded after being queued.

### Screenshots

https://github.com/user-attachments/assets/0577c788-5d88-4b71-bf5a-312188fdbe78

### Relevant log output
```console

```
### Additional context

I noticed that `mepo` is a shellscript wrapper to execute the `mepo` program with all the necessary dependencies in the program's path. Perhaps there is some kind of error there? Maybe a race condition due to it not working with multiple CPUs?

### System metadata
```
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.12, NixOS, 26.11 (Zokor), 26.11.20260610.9ae611a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/gw7fxaw8z5szcqlzyzcnrshzi60zj664-source`
```
### Notify maintainers

@sikmir @McSinyx @laalsaas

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
GitHub: https://github.com/NixOS/nixpkgs/issues/532376
