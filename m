From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/telegraf: pkgs.formats.toml in 26.11 generates TOML that Telegraf rejects
Date: Mon, 30 Nov 2026 19:20:47 +0000
Message-ID: <595743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595743
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (26.11)

### Describe the bug

The `services.telegraf` module uses `pkgs.formats.toml` to generate Telegraf's config file. It looks like 701d8bd46b52d215253c5a33daa262c2b9e01c91 in 26.11 switched this to a new serialization library. The new library generates multi-line strings that Telegraf rejects as invalid YAML.

### Steps to reproduce

Configure a Telegraf component with a multi-line string, such as
```nix
      services.telegraf.extraConfig.processors.starlark = [{
        alias = "sysctl";
        namepass = ["sysctl"];
        source = ''
          def apply(metric):
            variable = metric.tags.pop("path").removeprefix("/proc/sys/").replace("/", ".")
            metric.fields[variable] = metric.fields.pop("value")
            return [metric]
        '';
      }];
```

Telegraf will fail to start with

```
loading config file /nix/store/ygbdavqy05s5zz1j1ml8bhpmaff1i34k-config.toml failed: error parsing data: line 178: invalid TOML syntax
```

The line number will point to the second line of the string (the one containing the double quote).

In nixpkgs 26.11, the generated TOML looks like:

```toml
[[processors.starlark]]
alias = "sysctl"
namepass = ["sysctl"]
source = """
def apply(metric):
  variable = metric.tags.pop("path").removeprefix("/proc/sys/").replace("/", ".")
  metric.fields[variable] = metric.fields.pop("value")
  return [metric]
"""
```

In nixpkgs 26.05, the (working) generated TOML looks like:

```toml
[[processors.starlark]]
alias = "sysctl"
namepass = ["sysctl"]
source = "def apply(metric):\n  variable = metric.tags.pop(\"path\").removeprefix(\"/proc/sys/\").replace(\"/\", \".\")\n  metric.fields[variable] = metric.fields.pop(\"value\")\n  return [metric]\n"
```

### Expected behaviour

The `services.telegraf` module should generate a config file that Telegraf is happy to load. I'm not sure if the better solution is to fix `pkgs.formats.toml` to not generate multi-line strings or to change Telegraf to use a different mechanism to generate the config file.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

# Working 26.05:
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.4, NixOS, 26.05 (Yarara), 26.05.20261121.94c3211`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/3p0ddd5wr08l0dqcwsp3vcq7aqgz81ga-source`
# I'm not sure how to get the corresponding output for the 26.11 that's failing to activate.

### Notify maintainers

For telegraf: @Mic92 @roblabla @timstott @zowoq 
For pkgs/pkgs-lib/formats/toml (based on commit author): @figsoda 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/595743
