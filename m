From: "ActuallyRuben" <ActuallyRuben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/hydra: hydra-init fails to start
Date: Sat, 24 Oct 2026 10:51:17 +0000
Message-ID: <578276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578276
X-GitHub-Login: ActuallyRuben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Initial setup of the hydra service fails to create the postgres database, due to the following line in the initscript:
```
runuser -u postgres /nix/store/kr1ya3vi0v2hx302y84gx930plq6mss1-postgresql-15.19/bin/createdb -O hydra hydra
```
Resulting in the following error
```
hydra-init-pre-start[861137]: runuser: invalid option -- 'O'
hydra-init-pre-start[861137]: Try 'runuser --help' for more information.
```


### Steps to reproduce

On a system which hasn't had hydra installed beforehand
configure hydra with something like the following:
```nix
services.hydra = {
  enable = true;
  hydraURL = "http://localhost:3000"; # externally visible URL
  notificationSender = "hydra@localhost"; # e-mail of Hydra service
  # a standalone Hydra will require you to unset the buildMachinesFiles list to avoid using a nonexistant /etc/nix/machines
  buildMachinesFiles = [];
  # you will probably also want this, otherwise *everything* will be built from scratch
  useSubstitutes = true;
};
```

On switching to the new configuration, an error will occur because hydra-init failed to start.

### Expected behaviour

I would expect the service to run without issues

### Screenshots

_No response_

### Relevant log output

```console
Oct 24 12:11:25 systemd[1]: Starting hydra-init.service...
Oct 24 12:11:25 runuser[861129]: pam_unix(runuser:session): session opened for user postgres(uid=71) by (uid=0)
Oct 24 12:11:25 runuser[861129]: pam_unix(runuser:session): session closed for user postgres
Oct 24 12:11:25 hydra-init-pre-start[861137]: runuser: invalid option -- 'O'
Oct 24 12:11:25 hydra-init-pre-start[861137]: Try 'runuser --help' for more information.
Oct 24 12:11:25 systemd[1]: hydra-init.service: Control process exited, code=exited, status=1/FAILURE
Oct 24 12:11:25 systemd[1]: hydra-init.service: Failed with result 'exit-code'.
Oct 24 12:11:25 systemd[1]: Failed to start hydra-init.service.
```

### Additional context

This issue has occurred before, and was fixed by #182713, but this fix was undone by #512629.

I think the relevant line should be changed to:
```
runuser -u ${config.services.postgresql.superUser} -- ${config.services.postgresql.package}/bin/createdb -O hydra hydra
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.05 (Yarara), 26.05.20261021.da6dc0e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `""`
 - nixpkgs: `/nix/store/79yk23h8x7vyv0z38xdjx46ddcj0nglv-source`


### Notify maintainers

@Conni2461 @dasJ @helsinki-Jo @Mindavi 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/578276
