From: "c33howard" <c33howard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vivaldi-ffmpeg-codecs: hevc playback fails
Date: Sat, 17 Oct 2026 18:33:44 +0000
Message-ID: <575353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575353
X-GitHub-Login: c33howard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The combination of vivaldi and vivaldi-ffmpeg-codecs in unstable fails on hevc playback.  You can observe this at the hevc playback test site here: https://lf-tk-sg.ibytedtos.com/obj/tcs-client-sg/resources/video_demo_hevc.html

Updating vivaldi-ffmpeg-codecs to the latest snap (version 123 for x86_64) solves this.

Here's my vivaldi-ffmpeg-codecs override that works on my x86_64 machine; I don't have an aarch64 to test:

```
    vivaldi-ffmpeg-codecs = unstable.vivaldi-ffmpeg-codecs.overrideAttrs (old: {
      version = "0-unstable-2026-08-25";
      src = {
        x86_64-linux = pkgs.fetchurl {
          url = "https://api.snapcraft.io/api/v1/snaps/download/XXzVIXswXKHqlUATPqGCj2w2l7BxosS8_123.snap";
          hash = "sha256-53lnmfTmyZiCpUUkiCkRhtSal00ZfBeRqqFx82roQHU=";
        };
        aarch64-linux = pkgs.fetchurl {
          url = "https://api.snapcraft.io/api/v1/snaps/download/XXzVIXswXKHqlUATPqGCj2w2l7BxosS8_122.snap";
          hash = "sha256-ryBJy+qqE/+dsnAINjwgmgI7bO6EueDiH4Q7O7AON6s=";
        };
      }.${pkgs.stdenv.hostPlatform.system};
```

### Steps to reproduce

Go to https://lf-tk-sg.ibytedtos.com/obj/tcs-client-sg/resources/video_demo_hevc.html and observe that the videos do not render.  Apply the override and observe that the videos play.

### Minimal reproducer

```nix
I used claude to help generate this minimal flake.


{
  description = "Minimal repro: HEVC/H.265 playback fails in Vivaldi on both nixos-26.05 and nixpkgs-unstable";

  inputs = {
    nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs = { self, nixpkgs-stable, nixpkgs-unstable }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" ];

      mkVivaldi = nixpkgsInput: system:
        let
          pkgs = import nixpkgsInput {
            inherit system;
            config.allowUnfree = true;
          };
        in
        pkgs.vivaldi.override {
          proprietaryCodecs = true;
          enableWidevine = true;
        };

      forAllSystems = f: nixpkgs-unstable.lib.genAttrs systems f;
    in
    {
      packages = forAllSystems (system: {
        vivaldi-stable = mkVivaldi nixpkgs-stable system;
        vivaldi-unstable = mkVivaldi nixpkgs-unstable system;
      });

      apps = forAllSystems (system: {
        vivaldi-stable = {
          type = "app";
          program = "${mkVivaldi nixpkgs-stable system}/bin/vivaldi";
        };
        vivaldi-unstable = {
          type = "app";
          program = "${mkVivaldi nixpkgs-unstable system}/bin/vivaldi";
        };
      });
    };
}
```

### Expected behaviour

https://lf-tk-sg.ibytedtos.com/obj/tcs-client-sg/resources/video_demo_hevc.html videos play

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

26.05 has a similar problem.  (It doesn't launch with stable vivaldi and stable vivaldi-ffmpeg-codecs, but stable vivaldi + unstable vivaldi-ffmpeg-codecs has the same issue.)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.56, NixOS, 26.05 (Yarara), 26.05.20261015.26f4107`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/c7w4dnzdyg31wrnx56y17wihi5zaibsl-source`


### Notify maintainers

@betaboon 
@cawilliamson 
@FPtje 
@sarahec 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/575353
