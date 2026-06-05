From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] factor: deploy script reports its path (fixes 0.101 compat) + setting 0.101 as the default
Date: Fri, 05 Jun 2026 11:32:56 +0000
Message-ID: <527945.rc3362351142@nixpkgs.nixlore.dev>
In-Reply-To: <527945.patch.dde6eefd58cc@nixpkgs.nixlore.dev>
References: <527945@nixpkgs.nixlore.dev> <527945.patch.dde6eefd58cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527945#discussion_r3362351142
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/mk-factor-application.nix b/pkgs/development/compilers/factor-lang/mk-factor-application.nix
> @@ -31,30 +31,47 @@ in
> [...]
> +      ! to the source’s mode, 0o444. The blocked syscall returns
> +      ! EACCES, crashing the deploys. The method override skips the
> +      ! set-file-permissions call (Nix will manage its output
> +      ! permissions).
> +      !
> +      ! Surfaced with Factor 0.101 which added icon PNG resources to
> +      ! the definitions.icons vocab to copy-vocab-resources.
> +      M: unix copy-file call-next-method ;

This method override is small… but I’m not 100% sure if it’s long-term-ready (not that it can’t be fixed in the future) altho it seems safe enough. This `EACCES` issue was causing so many headaches since it seems the adding the path was just about ready to cross the line as the hello test, while not fully trivial, wasn’t copying any resources to trigger this. When I tried it on a “real” project this patchset failed. This seems like the most minimal solution to the issue: skip over the permission setting code.

I had even set up 2 VM tests to chase down whether this was one of those rare ZFS-specific issues, but ext4 failed the `chmod` too. This was after building on ext4, tmpfs, & ZFS manually, statefully using `factor` to not see the bug surface.
