From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pyprland: fail to launch pypr binary
Date: Fri, 28 Nov 2025 19:59:21 +0000
Message-ID: <466040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466040
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I have installed the pyprland package system-wide in my NixOS.
And after  I created the configuration file pyprland.toml and then tried to launch `pypr` it fails at a version check.

### Steps to reproduce

1. Add `pyprland` to the system's packages.
```
environment.systemPackages = with pkgs; [ pyprland ];
```
2. Create a pyprland.toml file in `.config/hypr/pyprland.toml`
```
# Pyprland plugin management tool.
  home.file.".config/hypr/pyprland.toml".source = (pkgs.formats.toml { }).generate "pyprland-config" {

    pyprland = {
      plugins = [ "magnify" ];
    };
  };
```
3. Run `pypr`
4. Get the following output
```
Fail to parse version tag "unknown"
Traceback (most recent call last):
  File "/nix/store/ws47gl22mm63fb6vyhhc9d3gqavps4v8-pyprland-2.4.7/lib/python3.13/site-packages/pyprland/plugins/pyprland.py", line 41, in init
    self.__set_hyprland_version(version_str[1:] if version_str.startswith("v") else version_str, auto_increment)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ws47gl22mm63fb6vyhhc9d3gqavps4v8-pyprland-2.4.7/lib/python3.13/site-packages/pyprland/plugins/pyprland.py", line 100, in __set_hyprland_version
    split_version = [int(i) for i in version_str.split(".")[:3]]
                     ~~~^^^
ValueError: invalid literal for int() with base 10: 'unknown'
Fail to parse version information: {'branch': 'unknown', 'commit': 'unknown', 'version': '0.52.1', 'dirty': False, 'commit_message': 'unknown', 'commit_date': 'unknown', 'tag': 'unknown', 'commits': '0', 'buildAquamarine': '0.9.5', 'buildHyprlang': '0.6.5', 'buildHyprutils': '0.10.2', 'buildHyprcursor': '0.1.13', 'buildHyprgraphics': '0.3.0', 'systemAquamarine': 'unknown', 'systemHyprlang': 'unknown', 'systemHyprutils': 'unknown', 'systemHyprcursor': 'unknown', 'systemHyprgraphics': 'unknown', 'flags': []} - using default
```

### Expected behaviour

To be able to execute pypr command along with arguments like "pypr zoom"

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7-zen1, NixOS, 26.05 (Yarara), 26.05.20251127.2fad6ea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/fqyqwsw82v7jr6ncgrrg7cama5sl577r-source`

### Notify maintainers
@iliayar 
@JohnRTitor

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
GitHub: https://github.com/NixOS/nixpkgs/issues/466040
