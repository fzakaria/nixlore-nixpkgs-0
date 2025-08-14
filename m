From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: start vconsole-setup service after local-fs.target
Date: Thu, 14 Aug 2025 07:44:12 +0000
Message-ID: <430883.c3187322839@nixpkgs.nixlore.dev>
In-Reply-To: <430883@nixpkgs.nixlore.dev>
References: <430883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430883#issuecomment-3187322839
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All I can deduce from this log is /nix is not mounted in time for vconsole-setup. If we just delay the service a bit until after local-fs.target, it works as expected.

As I said before, this does not make sense: the purpose of stage-1 is to mount the root (and whatever contains `/nix`) and start pid 1. The systemd binary itself is loaded from `/nix`, so how can a systemd service in stage-2 tell you that `/nix` is not mounted?

> systemd[1]: File System Check on Root Device was skipped because of an unmet condition check (ConditionPathIsReadWrite=!/).
> systemd-tmpfiles[1144]: Opening file "/tmp/.X11-unix/X0" failed, proceeding without lock: No such device or address

These again suggest that your root file system is broken; not very surprising if you're using an experimental one.
It may be corrupted, or maybe it's doing some strange asynchronous loading where only some paths are available.

Anyway, whatever your issue is, systemd-vconsole-setup is not at fault: you're having the same error in unrelated services, and services can assume the root file system to exist when they're started.

Also, systemd-vconsole-setup is a base systemd unit, used unmodified in NixOS. If you think its implementation is incorrect you should report this to systemd upstream.
