From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nspawn: skip root-only operations for `switch-to-configuration` in nspawn driver
Date: Wed, 24 Jun 2026 15:52:34 +0000
Message-ID: <533439.rc3468454208@nixpkgs.nixlore.dev>
In-Reply-To: <533439.patch.a7442b6929ee@nixpkgs.nixlore.dev>
References: <533439@nixpkgs.nixlore.dev> <533439.patch.a7442b6929ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533439#discussion_r3468454208
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -146,9 +146,10 @@ Some advantages of virtual machines over containers are:
> [...]
>  - Virtual machines allow testing NixOS modules that use systemd's namespacing options (such as `ProtectSystem=` or `MountAPIVFS=`).
> -- Virtual machines allow testing [`spcialisation`](options.html#opt-specialisation).
> -  (Switching to a specialisation requires the creation of SUID/SGID wrappers, which is disallowed in `systemd-nspawn` within the Nix sandbox.)
> -- Virtual machines allow the execution of `setuid` binaries.
> +- Virtual machines allow the execution of `setuid` binaries. Activating a
> +  [`specialisation`](options.html#opt-specialisation) works under `systemd-nspawn`,
> +  but the wrappers it creates are non-setuid in the sandbox, so a specialisation
> +  that depends on real privilege escalation (e.g. `sudo`) still needs a VM.

I think it might not be clear to the readers how `setuid` binaries are connected to `specialisation`. Maybe we can drop the second sentence completely? (Since, if I understand correctly, the ability to do real privilege escalation via `sudo` does not depend on `specialisation`.)
