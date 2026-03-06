From: "Borgvall" <Borgvall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: alpaca: fails to retrieve added models
Date: Fri, 06 Mar 2026 09:32:34 +0000
Message-ID: <497146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497146
X-GitHub-Login: Borgvall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

At startup Alpaca 9.2.0 shows an error message "Could not retrieve added models.". Consequently one can not select any model to chat with.

### Steps to reproduce

1. Enable `services.ollama`
2. Install `alpaca`
3. Start Alpaca

### Expected behaviour

Alpaca finds the same models as `ollama list`.

### Screenshots

_No response_

### Relevant log output

```console
[johannes@johannes-pc:~]$ LANG=C alpaca
INFO	[main.py | main] Alpaca version: 9.2.0
[2026-03-06 10:15:33.533] [MANGOHUD] [info] [blacklist.cpp:83] process 'python3.13' is blacklisted in MangoHud
ERROR	[ollama_instances.py | get_local_models] Illegal header value b'Bearer '
INFO	[window.py | closing_app] Closing app...

[johannes@johannes-pc:~]$ LANG=C ollama list
NAME              ID              SIZE      MODIFIED
ministral-3:3b    f04aa1c738f6    3.0 GB    10 hours ago
```

### Additional context

```nix
{ config, pkgs, ... }:

{
  services.ollama = {
    enable = true;
    package = pkgs.ollama-vulkan;
  };

  environment.systemPackages = with pkgs; [
    alpaca
  ];
}
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.5, NixOS, 26.05 (Yarara), 26.05.20260304.80bdc1e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/4cbg4rsanwlrgpgrw1926lxhy1723k70-source`

### Notify maintainers

@Aleksanaa @Gliczy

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
GitHub: https://github.com/NixOS/nixpkgs/issues/497146
