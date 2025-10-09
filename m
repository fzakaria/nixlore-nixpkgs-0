From: "usovalx" <usovalx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Add /run/wrappers/bin to the script PATH. Some commands (e.g. smart) rely on being able to run sudo
Date: Thu, 09 Oct 2025 11:28:47 +0000
Message-ID: <450151.c3385425286@nixpkgs.nixlore.dev>
In-Reply-To: <450151@nixpkgs.nixlore.dev>
References: <450151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450151#issuecomment-3385425286
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, after thinking about it for a bit longer, it probably should NOT add direct non-optional dependency on sudo.

This will break any zfs setups that are trying to build a system without sudo, or using any of the multitude of sudo replacements.

I guess it should use something like ‘/etc/zfs/zpool.d/_sudo_wrapper’ and have that configured at nixos-rebuild time to be either symlink to an actual sudo, or a pass-through wrapper script.
