From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-oomd: add `After=swap.target` to fix swap detection issues
Date: Sun, 31 Aug 2025 20:08:20 +0000
Message-ID: <438995.r3171777556@nixpkgs.nixlore.dev>
In-Reply-To: <438995@nixpkgs.nixlore.dev>
References: <438995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438995#pullrequestreview-3171777556
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I checked the comment is actually accurate with this, and indeed this `After` is added in the 258 RCs already:
https://github.com/systemd/systemd/blob/v258-rc3/units/systemd-oomd.service.in#L15

the `After=systemd-sysusers.service` is already included in 257.8, so technically we could drop that before 258:
https://github.com/systemd/systemd/blob/v257.8/units/systemd-oomd.service.in#L23
But it doesn't hurt having that here, and we also do not have 257.8 yet. Plus, that wasn't added in this PR, so no need to worry.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
