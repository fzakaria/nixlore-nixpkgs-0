From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] factor: deploy script reports its path (fixes 0.101 compat) + setting 0.101 as the default
Date: Fri, 05 Jun 2026 13:37:40 +0000
Message-ID: <527945.rc3363000019@nixpkgs.nixlore.dev>
In-Reply-To: <527945.rc3362351142@nixpkgs.nixlore.dev>
References: <527945@nixpkgs.nixlore.dev> <527945.rc3362351142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527945#discussion_r3363000019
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

https://github.com/factor/factor/blob/0.101/basis/io/directories/unix/unix.factor#L41-L43

^ `copy-file` to override

https://github.com/factor/factor/blob/0.101/basis/io/files/info/unix/unix.factor#L175-L176

^ syscall
