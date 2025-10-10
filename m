From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fstrim: enable Persistent and RandomizedDelaySec
Date: Fri, 10 Oct 2025 16:13:30 +0000
Message-ID: <448477.c3390995950@nixpkgs.nixlore.dev>
In-Reply-To: <448477@nixpkgs.nixlore.dev>
References: <448477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448477#issuecomment-3390995950
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't change my point though: if that's the case, you could still just set Persistent=yes on the service and if people don't want it, they can still turn it off.

> What I am saying is that having Persistent=True is a much better default value for anyone who does not explicitly investigate how the service is configured.

If I understand the comment correctly (please correct me if I'm wrong), the suggested change is to not make a `persistent` and `randomizedDelay` option, and rather just set `systemd.services.fstrim.serviceConfig.Persistent = true` without any new options. If someone really wants or needs to turn it off (probably rare), they could do `systemd.services.fstrim.serviceConfig.Persistent = lib.mkForce false`.
