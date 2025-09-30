From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Tue, 30 Sep 2025 08:59:23 +0000
Message-ID: <445583.r3283291120@nixpkgs.nixlore.dev>
In-Reply-To: <445583@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#pullrequestreview-3283291120
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I couldn't fully test the behavior on my GNOME environment.
I first used Wayland mode, but `ringboard-wayland` raised the following error, which prevented me from adding or getting entries in GNOME:
```console
> ringboard-wayland
Error: compositor does not implement necessary interface: zwlr_data_control_manager_v1
```
I then switched to X11 mode. Copied entries appear to be added to ringboard correctly, as I can see them in both egui and tui.
However, selecting and confirming an entry ran a Remote Desktop window on my GNOME instead of pasting the entry content.

https://github.com/user-attachments/assets/88aa571c-673a-49fe-8fdf-c57e3e361ed1

I'm not sure if the issue at https://github.com/SUPERCILEX/clipboard-history/issues/16 is related to these behaviors.
Given these limitations, I cannot provide a review of the PR's complete user experience.
Since it may work fine on other DEs, I have no objection to merging this PR.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445583`
Commit: `72835447b0e75731c7de8a4dd9d2229197f8369b`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- ringboard
- ringboard-wayland

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- ringboard
- ringboard-wayland

Reviewed-by: kachick <kachick@users.noreply.github.com>
