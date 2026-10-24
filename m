From: "qzgpm" <qzgpm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pywal16
Date: Sat, 24 Oct 2026 01:54:13 +0000
Message-ID: <578131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578131
X-GitHub-Login: qzgpm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

I hit this while building my home-manager config, which has `pywal` in
`home.packages`. It resolves to pywal16 3.8.15 on my pinned nixpkgs. To
reproduce directly:

nix build github:NixOS/nixpkgs/02c087f3fe673c9e317f206a627cb6b910336dbe#pywal16

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/350427560

### Relevant log output

```console
structuredAttrs is enabled
...
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
both man/ and share/man/ exist!
shrinking RPATHs of ELF executables and libraries in /nix/store/65rr8m12vp2has20sg9hjzrvzfmv36ra-pywal16-3.8.15-dist
checking for references to /build/ in /nix/store/65rr8m12vp2has20sg9hjzrvzfmv36ra-pywal16-3.8.15-dist...
patching script interpreter paths in /nix/store/65rr8m12vp2has20sg9hjzrvzfmv36ra-pywal16-3.8.15-dist
shrinking RPATHs of ELF executables and libraries in /nix/store/q9drz3rs27q4zvs4hg4vjg995i8g7vq7-pywal16-3.8.15
checking for references to /build/ in /nix/store/q9drz3rs27q4zvs4hg4vjg995i8g7vq7-pywal16-3.8.15...
gzipping man pages under /nix/store/q9drz3rs27q4zvs4hg4vjg995i8g7vq7-pywal16-3.8.15/share/man/
patching script interpreter paths in /nix/store/q9drz3rs27q4zvs4hg4vjg995i8g7vq7-pywal16-3.8.15
stripping (with command strip and flags -S -p) in /nix/store/q9drz3rs27q4zvs4hg4vjg995i8g7vq7-pywal16-3.8.15/lib /nix/store/q9drz3rs27q4zvs4hg4vjg995i8g7vq7-pywal16-3.8.15/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/q9drz3rs27q4zvs4hg4vjg995i8g7vq7-pywal16-3.8.15/bin/wal'...

Builder called die: makeWrapper doesn't understand the arg --prefix PATH : /nix/store/8v793n92zi6apwmazy23gqhc8raszg6p-imagemagick-7.1.2-34/bin
Backtrace:
197 makeShellWrapper /nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/nix-support/setup-hook
236 wrapProgramShell /nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/nix-support/setup-hook
224 wrapProgram /nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/nix-support/setup-hook
117 wrapPythonProgramsIn /nix/store/mw0ig85pzph4iz82jq9jgrxcan8sgbsv-wrap-python-hook/nix-support/setup-hook
4 wrapPythonPrograms /nix/store/mw0ig85pzph4iz82jq9jgrxcan8sgbsv-wrap-python-hook/nix-support/setup-hook
264 _callImplicitHook /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
281 _eval /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
220 runHook /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1666 fixupPhase /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1771 runPhase /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1826 genericBuild /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.56, NixOS, 26.11 (Zokor), 26.11.20261020.02c087f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/87lfqfz7mc5dm4w75qikxhd6lkr9jisr-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/578131
