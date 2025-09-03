From: "mmarquez76" <mmarquez76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlab: manual PostgreSQL upgrade instructions missing
Date: Wed, 03 Sep 2025 21:01:24 +0000
Message-ID: <439974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439974
X-GitHub-Login: mmarquez76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I recently updated my entire system with `nix-channel --update` and then rebuilt. After rebuilding, a message (which I forgot to save) came up directing me to the PostgreSQL manual upgrade guide for NixOS, and now if I attempt to rebuild my config any more, `gitlab-db-config.service` fails to start.

This is the output of `journalctl -xeu gitlab-db-config`:
```
d7nkfcz5k281gy8pl3l7hlryzywkf8ia-gitlab-db-config[276303]: I, [2025-09-03T16:48:14.290968 #276303]  INFO -- : Raven 3.1.2 configured not to capture errors: DSN not>
d7nkfcz5k281gy8pl3l7hlryzywkf8ia-gitlab-db-config[276303]: I, [2025-09-03T16:48:17.960232 #276303]  INFO -- : Migrating to RemoveForeignKeysFromU2fRegistrationsTab>
d7nkfcz5k281gy8pl3l7hlryzywkf8ia-gitlab-db-config[276303]: rake aborted!
d7nkfcz5k281gy8pl3l7hlryzywkf8ia-gitlab-db-config[276303]: StandardError: An error has occurred, all later migrations canceled:
d7nkfcz5k281gy8pl3l7hlryzywkf8ia-gitlab-db-config[276303]: Table 'u2f_registrations' has no foreign key for users
```

This is the error message I get when I try to follow the [manual upgrade instructions](https://nixos.org/manual/nixos/stable/#module-services-postgres-upgrading) linked in the message that came up when upgrading:
```      
         … while calling the 'head' builtin

         at /nix/store/wzx1ba5hqqfa23vfrvqmfmkpj25p37mr-source/lib/attrsets.nix:1575:11:

         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while evaluating the attribute 'value'

         at /nix/store/wzx1ba5hqqfa23vfrvqmfmkpj25p37mr-source/lib/modules.nix:809:9:

          808|     in warnDeprecation opt //
          809|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          810|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'finalPackage' missing

       at /nix/store/4rgvfcmc1pdjrj17a1iyp15qm4sh2zc2-source/hosts/homelab-1/services/postgres-updating.nix:34:26:

           33|         export OLDDATA="${cfg.dataDir}"
           34|         export OLDBIN="${cfg.finalPackage}/bin"
             |                          ^
           35|
```

I looked into it and it appears `finalPackage` is missing because I use GitLab's internal PostgreSQL instance instead of a standalone one. In other words, the linked instructions in the message that came up seem to be wrong.

I searched all over but was unable to find NixOS-specific instructions for manually upgrading GitLab's included PostgreSQL install. 

### Steps to reproduce

1. Install NixOS version 24.05 and configure GitLab with `services.gitlab`
2. Upgrade your NixOS installation to NixOS 25.05
3. GitLab will show a warning to run a manual PostgreSQL upgrade, but that warning doesn't seem to appear anywhere else or in any logs to be viewed later
4. The manual upgrade instructions linked in the message do not actually resolve the problem in my experience.

### Expected behaviour

The provided instructions in the NixOS manual should resolve this issue, or there should be specific instructions for the GitLab NixOS package walking users through manually upgrading the integrated PostgreSQL instance.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.20240531.63dacb4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/wzx1ba5hqqfa23vfrvqmfmkpj25p37mr-source`

### Notify maintainers

@globin @krav @leona-ya @talyz @yayayayaka

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/439974
