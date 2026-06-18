From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swap: trigger device readiness
Date: Thu, 18 Jun 2026 02:56:14 +0000
Message-ID: <530286.rc3432691714@nixpkgs.nixlore.dev>
In-Reply-To: <530286.patch.a8f871c14831@nixpkgs.nixlore.dev>
References: <530286@nixpkgs.nixlore.dev> <530286.patch.a8f871c14831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530286#discussion_r3432691714
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -329,6 +334,7 @@ in
>                    )
>                  } ${sw.device} ${sw.deviceName}
>                  mkswap ${sw.realDevice}

We should probably also change this to `${config.boot.systemd.package}/lib/systemd/systemd-makefs swap ${sw.realDevice}` for correctneess, as done in https://github.com/systemd/systemd/pull/15836, even if this alone doesn't fix the issue.
