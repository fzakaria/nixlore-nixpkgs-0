From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix too long TMPDIR detection
Date: Tue, 30 Jun 2026 21:12:04 +0000
Message-ID: <537167.rc3501873635@nixpkgs.nixlore.dev>
In-Reply-To: <537167.patch.b484df87605e@nixpkgs.nixlore.dev>
References: <537167@nixpkgs.nixlore.dev> <537167.patch.b484df87605e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537167#discussion_r3501873635
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py
> @@ -1,38 +1,85 @@
> [...]
> -# /run/user/1000/tmp.7hBqN2Fm5H (29)
> +# [0]: https://github.com/openssh/openssh-portable/blob/V_10_3_P1/sshconnect.h#L70
> +# [1]: https://github.com/openssh/openssh-portable/blob/V_10_3_P1/ssh.c#L1464-L1465
> +# [2]: https://github.com/openssh/openssh-portable/blob/V_10_3_P1/readconf.c#L345
> +# [3]: https://github.com/openssh/openssh-portable/blob/V_10_3_P1/openbsd-compat/sha1.h#L15
> +# [4]: https://github.com/openssh/openssh-portable/blob/V_10_3_P1/readconf.c#L360
> +# [5]: https://github.com/openssh/openssh-portable/blob/V_10_3_P1/misc.c#L1627
> +SSH_PERCENT_C_LENGTH: Final = 40

Let's make this clear that the only reason this exists is because of OpenSSH implementation.

```suggestion
OPENSSH_PERCENT_C_LENGTH: Final = 40
```
