From: "nelind3" <nelind3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/kmscon: default kmscon config causes pam_systemd to not start a user session
Date: Sat, 11 Jul 2026 21:05:45 +0000
Message-ID: <540854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540854
X-GitHub-Login: nelind3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Since #520693 kmscon by default is configured to claim a seat with libseat. However this (at least with the logind backend to libseat that gets used on NixOS) also causes kmscon to start a logind session as root. When `login` then ends up calling `pam_systemd` during the `login` PAM stack this module refuses to start a new session for the user that is logging in because it has been launched under an existing logind session (the one kmscon created). This means that users end up logging into a logind session that is a session for root and not a session for them. This causes a variety of issues (like the kmscon-launch-gui issues the docs already mention) but most importantly it means that systemd will *not* start a user manager and will not start the users user services (pipewire, some ssh-agent setups, user specific systemd-tmpfile, some file indexing services, etc) which can be both surprising and problematic for many users use case.

### Steps to reproduce

1. Set `services.kmscon.enable = true;`
2. Log in to a TTY running kmscon
3. Run `loginctl session-status` which will show that the active session is for root
4. Run `systemctl --user status` which will fail with an error about not being able to get the user managers socket since the user manager isn't started

### Expected behaviour

The libseat support of kmscon should probably be disabled by default. It goes against quite a few of the ecosystems general assumptions of what part of the login process is responsible for what. I would not be surprised if other things end up having issues with this down the line. Having it enabled by default matches upstream but I'd argue upstreams decision here is bad and in the equivalent issue upstream changing to having libseat disabled by default has also been floated https://github.com/kmscon/kmscon/issues/403.

Alternatively we could spend some time trying to making the `login` we use for kmscon work around some of these issues which has also been mentioned in the upstream issue, however that seems to be a bit of an involved process and also seems to require the use of `seatd` instead of `logind` which is a non-starter for NixOS in my eyes. 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Equivalent issue on upstream https://github.com/kmscon/kmscon/issues/403

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11.20260708.0bb7ec5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/gdsajkamj68va7gl12sdqj4q562jg6rm-source`

### Notify maintainers

@hustlerone @ccicnce113424 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/540854
