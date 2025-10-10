From: "usovalx" <usovalx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Add /run/wrappers/bin to the script PATH. Some commands (e.g. smart) rely on being able to run sudo
Date: Fri, 10 Oct 2025 00:06:33 +0000
Message-ID: <450151.c3387830419@nixpkgs.nixlore.dev>
In-Reply-To: <450151@nixpkgs.nixlore.dev>
References: <450151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450151#issuecomment-3387830419
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify - zfs itself sanitized PATH for `/etc/zpool.d`, and it existing zfs wrapper kinda works it around by injecting custom PATH into all of these scripts: https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/zfs/generic.nix#L278-L296

Except this doens't work with `sudo smartctl`.
Given it's not a good idea to hardcode `sudo` path (given sudo-rs and friends), trampoline is a reasonable choice?
