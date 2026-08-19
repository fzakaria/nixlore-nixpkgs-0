From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kirocrew: init at 0.11.2
Date: Wed, 19 Aug 2026 18:42:22 +0000
Message-ID: <553381.rc3815778993@nixpkgs.nixlore.dev>
In-Reply-To: <553381.rc3797888417@nixpkgs.nixlore.dev>
References: <553381@nixpkgs.nixlore.dev> <553381.rc3797888417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553381#discussion_r3815778993
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kirocrew/package.nix b/pkgs/by-name/ki/kirocrew/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +  # ("AcpRuntime dead, rc=1"). Point kirocrew at the *unwrapped*, autoPatchelf'd
> +  # binary instead: no FHS bwrap, and its Nix-store interpreter/RPATH run fine on
> +  # their own (KiroCrew's ACP path never takes the --tui path that extracts the
> +  # generic-glibc bun the FHS env exists to host). kiro-cli is multi-call, so
> +  # resolving kiro-cli-chat/kiro-cli-term as siblings of this path still works.
> +  # --set-default: an explicit KIROCREW_KIRO_BIN in the user's env still wins.
> +  # macOS is untouched — there `kiro-cli` is already the unwrapped derivation and
> +  # Seatbelt delegation handles nesting, so this override is Linux-only.

Thanks, @SuperSandro2000 , for the review. I shortened the comments and made some other improvements.
