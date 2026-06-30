From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix too long TMPDIR detection
Date: Tue, 30 Jun 2026 21:12:12 +0000
Message-ID: <537167.rc3501874259@nixpkgs.nixlore.dev>
In-Reply-To: <537167.patch.b484df87605e@nixpkgs.nixlore.dev>
References: <537167@nixpkgs.nixlore.dev> <537167.patch.b484df87605e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537167#discussion_r3501874259
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py
> @@ -1,38 +1,85 @@
> [...]
> +# [5]: https://github.com/openssh/openssh-portable/blob/V_10_3_P1/misc.c#L1627
> +SSH_PERCENT_C_LENGTH: Final = 40
> +
> +# OpenSSH adds a suffix to the given control path [0].
> +# There's 1 character for a `.` separator, followed by 16 random characters [1].
> +# [0]: https://github.com/openssh/openssh-portable/blob/V_10_3_P1/mux.c#L1348
> +# [1]: https://github.com/openssh/openssh-portable/blob/V_10_3_P1/mux.c#L1324
> +SSH_CONTROL_PATH_SUFFIX_LENGTH: Final = 1 + 16

```suggestion
OPENSSH_CONTROL_PATH_SUFFIX_LENGTH: Final = 1 + 16
```
