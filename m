From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd/{homed,userdbd}: add module options, SSH integration support
Date: Mon, 11 Aug 2025 05:38:08 +0000
Message-ID: <432439.c3173328552@nixpkgs.nixlore.dev>
In-Reply-To: <432439@nixpkgs.nixlore.dev>
References: <432439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432439#issuecomment-3173328552
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To solve the UID >= 1000 issue, hypothetically speaking it's possible to patch [this section][1] of systemd, that decides the default user disposition when it's not set. Maybe it's possible to hardcode `nixbld` as a system disposition group, but then that will only cover the `nixbld` group and any other system user with a UID >= 1000 will still be broken.

[1]: https://github.com/systemd/systemd/blob/1405d46bf998b5a4b6f572a14ac88890828a405d/src/shared/user-record.c#L2062-L2092
