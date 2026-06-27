From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fixes systemd-boot assertion issue introduced by #535309
Date: Sat, 27 Jun 2026 10:37:43 +0000
Message-ID: <535825.c4816808463@nixpkgs.nixlore.dev>
In-Reply-To: <535825@nixpkgs.nixlore.dev>
References: <535825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535825#issuecomment-4816808463
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if manually specifying features is even a good idea since they can be inferred from the actual kernel config (for example `features.efiBootStub` == `CONFIG_EFI_STUB`)

Full mapping:

| nix kernel.features | Kconfig |
| --- | --- |
| `efiBootStub` | `CONFIG_EFI_STUB` |
| `netfilterRPFilter` | `CONFIG_IP_NF_MATCH_RPFILTER` |
| `ia32Emulation` | `CONFIG_IA32_EMULATION` (warning: need kernel parameter if `CONFIG_IA32_EMULATION_DEFAULT_DISABLED` is enabled!) |
