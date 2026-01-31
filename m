From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchFromGitLab fails for repositories within groups on GNOME GitLab
Date: Sat, 31 Jan 2026 19:08:40 +0000
Message-ID: <485701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485701
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to fetch from https://gitlab.gnome.org/World/Phosh/phosh:

```console
$ nix-build -E '(import ./. { }).fetchFromGitLab { domain = "gitlab.gnome.org"; group = "World"; owner = "Phosh"; repo = "phosh"; tag = "v0.51.0"; hash = ""; }'
[...]
trying https://gitlab.gnome.org/api/v4/projects/World%2FPhosh%2Fphosh/repository/archive.tar.gz?sha=refs%2Ftags%2Fv0.51.0
[...]
curl: (22) The requested URL returned error: 501
error: cannot download source from any mirror
error: Cannot build '/nix/store/7x2nrf4wwwkwh9zbh0xp3nvxbd25vk7a-source.drv'.
```

The `archive` API endpoint always returns 501 not implemented. I have been experiencing this the past few days with all GNOME GitLab repositories that have at least 3 slugs.

The gitlab.com instance seems to be fine, not sure if this is something specific to gitlab.gnome.org infra.

cc @NixOS/gnome

---
GitHub: https://github.com/NixOS/nixpkgs/issues/485701
