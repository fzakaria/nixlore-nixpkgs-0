From: "SebastianStork" <SebastianStork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/crowdsec: enrolling into the console doesn't work
Date: Sat, 27 Sep 2025 20:31:44 +0000
Message-ID: <446764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446764
X-GitHub-Login: SebastianStork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When you set `services.crowdsec.settings.console.tokenFile` to the file containing the enrollment key you get from the online console, nothing happens.

The reason is because the two checks in [this](https://github.com/NixOS/nixpkgs/blob/a5309fcd53ef6764fa075614b6d643a196724d30/nixos/modules/services/security/crowdsec.nix#L602-L608) part of the module definition are contradictory. First we check whether `tokenFile` is not null, then we check whether that same `tokenFile` doesn't exist and only if it doesn't, we do the enrollment. This has the result that we can never do the enrollment.

The solution is to remove the check `if [ ! -e "${cfg.settings.console.tokenFile}" ]; then`. I couldn't think of an extra check that would make sense here but please correct me if you do.

Now that we can finally enter the enrollment line, I noticed that the `cat` is not in path so I also changed it to `${lib.getExe' pkgs.coreutils "cat"}`. Now the enrollment works.

Should I make a pull request with those fixes?

### Steps to reproduce

```nix
systemd.tmpfiles.rules = [
  # See https://github.com/NixOS/nixpkgs/issues/445342
  "d /var/lib/crowdsec 0755 crowdsec crowdsec - -"
  # In contrast to the `lapi.credentialsFile`, the `capi.credentialsFile` must already exist beforehand
  "f /var/lib/crowdsec/online_api_credentials.yaml 0750 crowdsec crowdsec - -"
];

services.crowdsec = {
  enable = true;
  package = pkgs-unstable.crowdsec;

  settings = {
    general.api.server.enable = true;

    lapi.credentialsFile = "/var/lib/crowdsec/local_api_credentials.yaml";
    capi.credentialsFile = "/var/lib/crowdsec/online_api_credentials.yaml";

    console = {
      tokenFile = config.sops.secrets."crowdsec/enrollment-key".path;
      configuration = {
        share_manual_decisions = true;
        share_tainted = true;
        share_custom = true;
        console_management = false;
        share_context = true;
      };
    };
  };

  # Add a random acquisitions so that crowdsec doesn't complain
  localConfig.acquisitions = [
    {
      source = "journalctl";
      journalctl_filter = [ "-k" ];
      labels.type = "syslog";
    }
  ];
};
```

### Expected behaviour

Just setting `console.tokenFile` to a file containing the enrollment key should automatically enroll the security engine into the console

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.48, NixOS, 25.05 (Warbler), 25.05.20250925.25e53aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/vsa2x9ddj2gw260mj0v2ww4iwfny17vf-source`

### Notify maintainers

@M0ustach3 
@TornaxO7 
@06kellyjac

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
GitHub: https://github.com/NixOS/nixpkgs/issues/446764
