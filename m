From: "blue666man" <blue666man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ollama: DynamicUser is unconditionally set to true even when a static user account is set
Date: Mon, 26 Jan 2026 01:39:07 +0000
Message-ID: <483840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483840
X-GitHub-Login: blue666man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/ollama.nix#L223

The above line does not conditionally set this option for the systemd ollama service. Expected behavior is to not set it to true if services.ollama.user is not null.  This bug results in unreadable files since:

1. When DynamicUser=true, systemd maps the user to an internal UID in a private namespace
2. Files created this way appear as nobody:nogroup from outside
3. After service restarts, the namespace changes and the service can't access its own files

Net result is that ollama pull | run fails with a permission denied error.

### Steps to reproduce

# Snippet of a nix module:
## Ollama user and group
users.users.ollama = {
  isSystemUser = true;
  group = "ollama";
  home = "/var/lib/ollama";
  createHome = true;
};
users.groups.ollama = {};

## Ollama service with custom model directory
services.ollama = {
  enable = true;
  acceleration = "rocm";
  user = "ollama"; # Critical to bug reproduction
  group = "ollama";
  loadModels = [ "llama3.2:latest" "minimax-m2.1" "glm-4.7" ];
};

$ nixos-rebuild switch
$ ollama pull llama3.2 #or any other model

### Expected behaviour

DynamicUser=true only when services.ollama.user is null

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Workaround until this is fixed:
systemd.services.ollama.serviceConfig.DynamicUser = lib.mkForce false;

### System metadata

system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.31.2, channels(root): "", nixpkgs: /nix/store/0fwwi02hgwrsjbrrnlfyv76v9z7x1f1y-source

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/483840
