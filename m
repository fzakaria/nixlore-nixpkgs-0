From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanata: 1.11.0 -> 1.12.0
Date: Tue, 07 Jul 2026 23:46:02 +0000
Message-ID: <539186.rc3540328751@nixpkgs.nixlore.dev>
In-Reply-To: <539186.patch.20b6c326e50e@nixpkgs.nixlore.dev>
References: <539186@nixpkgs.nixlore.dev> <539186.patch.20b6c326e50e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539186#discussion_r3540328751
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanata/package.nix b/pkgs/by-name/ka/kanata/package.nix

darwin-specific bits in `update.sh` are broken:

```console
$ curl https://crates.io/api/v1/crates/karabiner-driverkit/0.3.1/download
{"errors":[{"detail":"We are unable to process your request at this time. This usually means that you are in violation of our API data access policy (https://crates.io/data-access). Please email help@crates.io and provide the request id 5810f228-7b1e-edb8-a656-4016a25fe294"}]}
```

@auscyber Could you take a look?

If there is no easy fix, we should disable darwin-specific bits of `update.sh` for now.
