From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/{k3s,rke2}: merge & cleanup
Date: Fri, 12 Dec 2025 10:39:31 +0000
Message-ID: <469788.rc2613749688@nixpkgs.nixlore.dev>
In-Reply-To: <469788.rc2610636134@nixpkgs.nixlore.dev>
References: <469788@nixpkgs.nixlore.dev> <469788.rc2610636134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469788#discussion_r2613749688
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rancher/single-node.nix b/nixos/tests/rancher/single-node.nix

Lets use `machine.wait_until_fails("systemctl list-units | grep containerd", timeout=5)` for timing issues. This still fails if a containerd unit is in `failed` (or similar) state.
