From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nspawn: skip root-only operations for `switch-to-configuration` in nspawn driver
Date: Mon, 22 Jun 2026 17:22:42 +0000
Message-ID: <533439.rc3454164537@nixpkgs.nixlore.dev>
In-Reply-To: <533439.rc3452419953@nixpkgs.nixlore.dev>
References: <533439@nixpkgs.nixlore.dev> <533439.rc3452419953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533439#discussion_r3454164537
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nspawn-activation.nix b/nixos/tests/nspawn-activation.nix
> @@ -0,0 +1,102 @@
> [...]
> +      machine.start()
> +      machine.wait_for_unit("multi-user.target", timeout=120)
> +
> +      # A real deploy runs `switch-to-configuration`; `test` triggers the same
> +      # activation scripts (`suid-sgid-wrappers`, `resolvconf`) without needing a
> +      # second generation. Drive the booted toplevel's own switcher inside the
> +      # container the way a deploy would. Bounded so a wedged activation fails
> +      # fast rather than hanging the run.

an activation that got stuck - i shortened this to remove it now
