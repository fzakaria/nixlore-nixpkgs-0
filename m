From: "ashuramaruzxc" <ashuramaruzxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: add Krisp patcher
Date: Sat, 11 Apr 2026 12:49:14 +0000
Message-ID: <506089.rc3068014717@nixpkgs.nixlore.dev>
In-Reply-To: <506089.patch.90cdc6283e79@nixpkgs.nixlore.dev>
References: <506089@nixpkgs.nixlore.dev> <506089.patch.90cdc6283e79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506089#discussion_r3068014717
X-GitHub-Login: ashuramaruzxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/patch-krisp.py b/pkgs/applications/networking/instant-messengers/discord/patch-krisp.py
> @@ -0,0 +1,179 @@
> [...]
> +
> +MAX_FUNC_SCAN = 512
> +MIN_FUNC_SZ = 32  # minimum expected bytes before signature
> +FUNC_ALIGN = 16
> +
> +ARM64_BL, ARM64_B = 0b100101, 0b000101  # branch-with-link, unconditional branch
> +ARM64_INSN_SZ = 4
> +ARM64_OP_SHIFT, IMM26_MASK, IMM26_SIGN_BIT, IMM26_NEG = 26, (1 << 26) - 1, 25, 1 << 26

```suggestion
ARM64_OP_SHIFT = 26
IMM26_MASK = (1 << 26) - 1
IMM26_SIGN_BIT = 25
IMM26_NEG 1 << 26
```
