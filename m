From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: compile with systemd support flag
Date: Sat, 25 Oct 2025 10:53:27 +0000
Message-ID: <440226.rc2462717097@nixpkgs.nixlore.dev>
In-Reply-To: <440226.patch.936c86ea0cf9@nixpkgs.nixlore.dev>
References: <440226@nixpkgs.nixlore.dev> <440226.patch.936c86ea0cf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440226#discussion_r2462717097
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/package.nix b/pkgs/by-name/ce/ceph/package.nix
> @@ -107,6 +107,7 @@
>  
>    # Linux Only Dependencies
>    linuxHeaders,
> +  systemd,

This input seems unused.

If Ceph's `-DWITH_SYSTEMD` doesn't actually introduce a dependency on `systemd` (I have not checked that yet), but only generates some unit text files that systemd can read, then I guess we don't even need a `withSystemd` argument, but can just generate those text files unconditionally.
