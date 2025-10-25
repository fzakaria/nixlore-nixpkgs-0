From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: compile with systemd support flag
Date: Sat, 25 Oct 2025 16:56:36 +0000
Message-ID: <440226.rc2462948470@nixpkgs.nixlore.dev>
In-Reply-To: <440226.rc2462717097@nixpkgs.nixlore.dev>
References: <440226@nixpkgs.nixlore.dev> <440226.rc2462717097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440226#discussion_r2462948470
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/package.nix b/pkgs/by-name/ce/ceph/package.nix
> @@ -107,6 +107,7 @@
>  
>    # Linux Only Dependencies
>    linuxHeaders,
> +  systemd,

Right, it was only added to support the `lib.meta.availableOn stdenv.hostPlatform systemd` availability check. The build flag does also enable support for `log/err_to_journald` (which is still off by default). So the unit text aren't the only effect. At the moment ceph's build time doesn't require the presence of systemd. Most of its interactions are either shelling out to systemd binaries or interacting with systemd sockets at runtime.

I'll leave it up to your judgment. As of the current release, `-DWITH_SYSTEMD` is likely harmless always enabled. I just don't know if this flag will enable other things in future releases.
