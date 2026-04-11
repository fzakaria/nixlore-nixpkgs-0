From: "ashuramaruzxc" <ashuramaruzxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: add Krisp patcher
Date: Sat, 11 Apr 2026 12:51:05 +0000
Message-ID: <506089.rc3068016432@nixpkgs.nixlore.dev>
In-Reply-To: <506089.patch.90cdc6283e79@nixpkgs.nixlore.dev>
References: <506089@nixpkgs.nixlore.dev> <506089.patch.90cdc6283e79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506089#discussion_r3068016432
X-GitHub-Login: ashuramaruzxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/patch-krisp.py b/pkgs/applications/networking/instant-messengers/discord/patch-krisp.py
> @@ -0,0 +1,179 @@
> [...]
> +MAX_FUNC_SCAN = 512
> +MIN_FUNC_SZ = 32  # minimum expected bytes before signature
> +FUNC_ALIGN = 16
> +
> +ARM64_BL, ARM64_B = 0b100101, 0b000101  # branch-with-link, unconditional branch
> +ARM64_INSN_SZ = 4
> +ARM64_OP_SHIFT, IMM26_MASK, IMM26_SIGN_BIT, IMM26_NEG = 26, (1 << 26) - 1, 25, 1 << 26
> +X86_CALL, X86_JMP, X86_BRANCH_SZ = 0xE8, 0xE9, 5  # near call/jmp + rel32

```suggestion
# near call/jmp + rel32
X86_CALL = 0xE8
X86_JMP, = 0xE9
X86_BRANCH_SZ = 5
```
