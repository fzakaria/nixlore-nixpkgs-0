From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Add /run/wrappers/bin to the script PATH. Some commands (e.g. smart) rely on being able to run sudo
Date: Thu, 09 Oct 2025 12:50:30 +0000
Message-ID: <450151.c3385723359@nixpkgs.nixlore.dev>
In-Reply-To: <450151@nixpkgs.nixlore.dev>
References: <450151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450151#issuecomment-3385723359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most importantly the sudo from the nix store used here has no setuid, so it will not have any priviliges. So the sudo could just be removed from the scripts.

---

> I guess it should use something like ‘/etc/zfs/zpool.d/_sudo_wrapper’ and have that configured at nixos-rebuild time to be either symlink to an actual sudo, or a pass-through wrapper script.

This is an kinda ugly hack.
