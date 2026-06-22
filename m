From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nspawn: skip root-only operations for `switch-to-configuration` in nspawn driver
Date: Mon, 22 Jun 2026 13:00:52 +0000
Message-ID: <533439.rc3452389401@nixpkgs.nixlore.dev>
In-Reply-To: <533439.patch.a7442b6929ee@nixpkgs.nixlore.dev>
References: <533439@nixpkgs.nixlore.dev> <533439.patch.a7442b6929ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533439#discussion_r3452389401
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nspawn-activation.nix b/nixos/tests/nspawn-activation.nix
> @@ -0,0 +1,102 @@
> [...]
> +#     container `/run` is effectively `noacl`, so it returns `ENOTSUP`.
> +#
> +# A build-time skip of those ops (keyed on `boot.isNspawnContainer`) lets
> +# activation finish, but then leaves a wrapper that aborts at *invocation*: the
> +# runtime security-wrapper queries its own `security.capability` xattr via
> +# `getxattr("/proc/self/exe", ...)` and fails with `Not supported` on the same
> +# noxattr store. The fix treats that `ENOTSUP`/`ENOSYS` exactly like the
> +# existing `ENODATA` "none set" path.

I would like if this comment was more concise.
