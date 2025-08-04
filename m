From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] honeyfetch: init at 1.5.0
Date: Mon, 04 Aug 2025 18:35:08 +0000
Message-ID: <430924.r3085352016@nixpkgs.nixlore.dev>
In-Reply-To: <430924@nixpkgs.nixlore.dev>
References: <430924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430924#pullrequestreview-3085352016
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430924`
Commit: `a952d1f3e5c3d8eeb9fd517243ce288a4e286f08`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- honeyfetch

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- honeyfetch

---

suggestion (non-blocking):

I think adding `meta.platforms` would help us track which platforms are supported in future package updates.
```nix
platforms = lib.platforms.linux;
```
The background is that libdrm doesn't support Darwin and nixpkgs-review doesn't build.

https://github.com/NixOS/nixpkgs/blob/874d515e03e7f8906669310aa1ca5b5208612924/pkgs/by-name/li/libdrm/package.nix#L85

I was confused because the upstream README said supporting Darwin.
I later found out that Darwin support was added after this version 1.5.0.

https://gitlab.com/ahoneybun/honeyfetch/-/commit/b8ef249b8a4cd2a376c86c83348fbf2315fab2a3

Reviewed-by: kachick <kachick@users.noreply.github.com>
