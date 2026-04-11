From: "ashuramaruzxc" <ashuramaruzxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: add Krisp patcher
Date: Sat, 11 Apr 2026 09:48:40 +0000
Message-ID: <506089.rc3067860154@nixpkgs.nixlore.dev>
In-Reply-To: <506089.patch.90cdc6283e79@nixpkgs.nixlore.dev>
References: <506089@nixpkgs.nixlore.dev> <506089.patch.90cdc6283e79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506089#discussion_r3067860154
X-GitHub-Login: ashuramaruzxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/patch-krisp.py b/pkgs/applications/networking/instant-messengers/discord/patch-krisp.py
> @@ -0,0 +1,179 @@
> [...]
> +                 if (insn >> ARM64_OP_SHIFT) in (ARM64_BL, ARM64_B)
> +                 and text_vm + i * ARM64_INSN_SZ + ((insn & IMM26_MASK) - ((insn >> IMM26_SIGN_BIT & 1) * IMM26_NEG)) * ARM64_INSN_SZ == target}
> +    else:
> +        funcs = {func_entries[bisect_right(func_entries, text_vm + (off - fstart)) - 1]
> +                 for off in range(fstart, fstart + text_sz - X86_BRANCH_SZ)
> +                 if mm[off] in (X86_CALL, X86_JMP)
> +                 and text_vm + (off - fstart) + X86_BRANCH_SZ + int.from_bytes(mm[off + 1 : off + 5], "little", signed=True) == target}
> +    return funcs.pop() if len(funcs) == 1 else None

Needs more comments as to what this structure does,
Preferably additional comments for shifts
