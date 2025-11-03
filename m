From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdm should use systemd-userdbd
Date: Mon, 03 Nov 2025 10:16:44 +0000
Message-ID: <458058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458058
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In [GNOME 49](https://github.com/NixOS/nixpkgs/pull/440720), GDM started to default to using `systemd-userdbd` to [dynamically create users](https://blogs.gnome.org/adrianvovk/2025/06/10/gnome-systemd-dependencies/) for each greeter instance. Unfortunately, I did not manage to make it work in time so I had to resort to hardcoding the greeter users:

https://github.com/NixOS/nixpkgs/blob/46391794055c11ed20e22656127d4f728dc1b263/nixos/modules/services/display-managers/gdm.nix#L189-L222

Tested with systemd 257.9 and https://github.com/NixOS/nixpkgs/pull/205121 but it always failed on various PAM issues.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/458058
