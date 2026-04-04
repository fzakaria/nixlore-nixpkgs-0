From: "nifoc" <nifoc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: frigate: Module 'tensorflow.keras' not found
Date: Sat, 04 Apr 2026 12:15:14 +0000
Message-ID: <506591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506591
X-GitHub-Login: nifoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When trying to train a custom state classification, the training step fails with the following error: `No module named 'tensorflow.keras'`.

### Steps to reproduce

1. Set up a custom state classification:

```
# This is just an example
classification = {
  custom = {
    XXX = {
      enabled = true;
      name = "XXX";
      threshold = 0.8;
      state_config = {
        motion = false;
        interval = 60;
        cameras = {
          CAMERA_NAME_HERE.crop = [
            0.6466577925651917
            0.43038371725880964
            0.7357943904720786
            0.5888487802043864
          ];
        };
      };
    };
  };
};
```

2. Classify a few of the images this will generate
3. Click the "Train Model" button

The training will fail basically immediately.

### Expected behaviour

`tensorflow.keras` should be found, so that the training can (hopefully) succeed.

### Screenshots

_No response_

### Relevant log output

```console
[2026-04-04 09:44:15] frigate.util.classification    ERROR   : Training failed for XXX: No module named 'tensorflow.keras'
Traceback (most recent call last):
  File "/nix/store/6zyyrg6sicz5l25h9i2vcnszgww5hqcp-frigate-0.17.1/lib/python3.13/site-packages/frigate/util/classification.py", line 169, in __train_classification_model
    from tensorflow.keras import layers, models, optimizers
ModuleNotFoundError: No module named 'tensorflow.keras'
[2026-04-04 09:44:15] frigate.util.classification    ERROR   : Training subprocess failed for XXX (exit code: 1)
```

### Additional context

Issues with importing `tensorflow.keras` (in `nixpkgs`) have been reported since 2024, so this generally appears to be a known issue.

I was not able to find an issue specially regarding the `frigate` package and `tensorflow.keras`.

There is a comment (https://github.com/NixOS/nixpkgs/issues/314235#issuecomment-2330908172) that suggests this might work, but I have not tried it:

```
my-python-packages = ps: with ps; [
  tensorflow-bin
  (keras.override {
       tensorflow = tensorflow-bin;
  })
];
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.20, NixOS, 26.05 (Yarara), 26.05.20260328.8110df5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /root/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/root/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/root/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/root/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/8ywqcanm1ggrrzl2fx22j6zd6gdl9x2w-lix-2.95.1/share`
 - nixpkgs: `/nix/store/dj9rm8vy5k06wsy0793xa5q9whlf1rv5-source`

### Notify maintainers

@mweinelt 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/506591
