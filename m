From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tuned: references to /usr/lib/tuned in scripts cause errors
Date: Fri, 29 Aug 2025 03:16:51 +0000
Message-ID: <438107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438107
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The tuned package has refs to /usr/lib/tuned which cause errors at runtime in the tuned log.

```
result/share/bash-completion/completions/tuned-adm
12:             COMPREPLY=( $(compgen -W "$(command find /usr/lib/tuned/profiles /etc/tuned/profiles -mindepth 1 -maxdepth 1 -type d -printf "%f\n")" -- "$cur" ) )

result/lib/tuned/profiles/spindown-disk/script.sh
3:. /usr/lib/tuned/functions

result/lib/tuned/profiles/powersave/script.sh
3:. /usr/lib/tuned/functions

result/lib/python3.13/site-packages/tuned/consts.py
26:RECOMMEND_DIRECTORIES = ["/usr/lib/tuned/recommend.d", "/etc/tuned/recommend.d"]
50:KERNEL_UPDATE_HOOK_FILE = "/usr/lib/kernel/install.d/92-tuned.install"

result/lib/tuned/profiles/cpu-partitioning/script.sh
3:. /usr/lib/tuned/functions
7:    mkdir -p "${TUNED_tmpdir}/usr/lib/dracut/hooks/pre-udev"
9:    cp 00-tuned-pre-udev.sh "${TUNED_tmpdir}/usr/lib/dracut/hooks/pre-udev/"

result/lib/tuned/profiles/laptop-ac-powersave/script.sh
3:. /usr/lib/tuned/functions

result/lib/tuned/profiles/realtime-virtual-host/script.sh
3:. /usr/lib/tuned/functions

result/lib/python3.13/site-packages/tuned/plugins/plugin_script.py
28:     Bash scripts can import the [filename]`/usr/lib/tuned/functions`
```

### Steps to reproduce

`rg /usr/lib/ (nix build .#tuned --print-out-paths --no-link)`

or change profile to powersave using tuned-ppd and look in `/var/log/tuned/tuned.log` for errors

### Expected behaviour

store paths

### Screenshots

_No response_

### Relevant log output

```console
1894   │ 2025-08-28 20:07:57,958 INFO     tuned.plugins.plugin_sysctl: reapplying system sysctl
1895   │ 2025-08-28 20:07:57,958 ERROR    tuned.plugins.plugin_sysctl: Syntax error in file /etc/sysctl.d/50-default.conf, line 27
1896   │ 2025-08-28 20:07:57,958 ERROR    tuned.plugins.plugin_sysctl: Syntax error in file /etc/sysctl.d/50-default.conf, line 32
1897   │ 2025-08-28 20:07:57,958 ERROR    tuned.plugins.plugin_sysctl: Syntax error in file /etc/sysctl.d/50-default.conf, line 37
1898   │ 2025-08-28 20:07:57,960 INFO     tuned.plugins.plugin_script: calling script '/nix/store/a3yjpqj79v4s1mgvaxy7z2s7y5jmv3kg-tuned-2.25.1/lib/tuned/profiles/powersave/script.sh' with arguments '['start']'
1899   │ 2025-08-28 20:07:57,969 ERROR    tuned.plugins.plugin_script: script '/nix/store/a3yjpqj79v4s1mgvaxy7z2s7y5jmv3kg-tuned-2.25.1/lib/tuned/profiles/powersave/script.sh' error output: '/nix/store/a3yjpqj79
       │ v4s1mgvaxy7z2s7y5jmv3kg-tuned-2.25.1/lib/tuned/profiles/powersave/script.sh: line 3: /usr/lib/tuned/functions: No such file or directory
1900   │ /nix/store/a3yjpqj79v4s1mgvaxy7z2s7y5jmv3kg-tuned-2.25.1/lib/tuned/profiles/powersave/script.sh: line 17: process: command not found'
1901   │ 2025-08-28 20:07:57,969 ERROR    tuned.plugins.plugin_script: script '/nix/store/a3yjpqj79v4s1mgvaxy7z2s7y5jmv3kg-tuned-2.25.1/lib/tuned/profiles/powersave/script.sh' returned error code: 127
1902   │ 2025-08-28 20:07:57,969 INFO     tuned.daemon.daemon: static tuning from profile 'powersave' applied
1903   │ 2025-08-28 20:07:59,249 INFO     tuned.daemon.daemon: stopping tuning
1904   │ 2025-08-28 20:07:59,249 INFO     tuned.plugins.plugin_script: calling script '/nix/store/a3yjpqj79v4s1mgvaxy7z2s7y5jmv3kg-tuned-2.25.1/lib/tuned/profiles/powersave/script.sh' with arguments '['stop', 'f
       │ ull_rollback']'
1905   │ 2025-08-28 20:07:59,251 ERROR    tuned.plugins.plugin_script: script '/nix/store/a3yjpqj79v4s1mgvaxy7z2s7y5jmv3kg-tuned-2.25.1/lib/tuned/profiles/powersave/script.sh' error output: '/nix/store/a3yjpqj79
       │ v4s1mgvaxy7z2s7y5jmv3kg-tuned-2.25.1/lib/tuned/profiles/powersave/script.sh: line 3: /usr/lib/tuned/functions: No such file or directory
1906   │ /nix/store/a3yjpqj79v4s1mgvaxy7z2s7y5jmv3kg-tuned-2.25.1/lib/tuned/profiles/powersave/script.sh: line 17: process: command not found'
1907   │ 2025-08-28 20:07:59,252 ERROR    tuned.plugins.plugin_script: script '/nix/store/a3yjpqj79v4s1mgvaxy7z2s7y5jmv3kg-tuned-2.25.1/lib/tuned/profiles/powersave/script.sh' returned error code: 127
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.1, NixOS, 25.11 (Xantusia), 25.11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.30.2`
 - nixpkgs: `/nix/store/69j4kar9r8hsl7ai2pgvksdh98wb1c7f-source`

### Notify maintainers

@getchoo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/438107
