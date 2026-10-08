From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/envfs: enabling breaks systemd.debug_shell
Date: Thu, 08 Oct 2026 20:13:44 +0000
Message-ID: <571855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571855
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since [4f4f18b9bb2c1de74137812d6738ab794d950664](https://github.com/NixOS/nixpkgs/commit/4f4f18b9bb2c1de74137812d6738ab794d950664)  systemd's debug_shell service tries to call `/bin/sh` directly (instead of a nix store path).

Because `envfs` prevents this binary from being created by the activation script https://github.com/NixOS/nixpkgs/blob/0cbf08e9ce95b94ea012e3a25ade1fecc92e64c1/nixos/modules/tasks/filesystems/envfs.nix#L76

And because `debug_shell.service` will start before `envfs` (or `envfs` might fail) the debug shell will fail.

This is really annoying because `debug_shell` is really a life saver when it works.

I'd be happy to submit a PR if you tell me how you would prefer this being fixed.

@nikstur @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/571855
