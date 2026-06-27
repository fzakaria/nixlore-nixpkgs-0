From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fixes systemd-boot assertion issue introduced by #535309
Date: Sat, 27 Jun 2026 11:13:53 +0000
Message-ID: <535825.c4817043271@nixpkgs.nixlore.dev>
In-Reply-To: <535825@nixpkgs.nixlore.dev>
References: <535825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535825#issuecomment-4817043271
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it really an issue that this config might not be a complete definition?

We have the choice between requiring the user to specify either:
- `features.efiBootStub = true`
- or `CONFIG_EFI_STUB` in its config file

if `CONFIG_EFI_STUB` is not in the config file, it might then be automatically enabled when building the package, and we wouldn't know from nix without using IDF, but we can simply not support this use-case ,and ask users to explicitly set `CONFIG_EFI_STUB` in their config files.
