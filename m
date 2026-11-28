From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: start nspawn in the supervisor subgroup
Date: Sat, 28 Nov 2026 19:57:14 +0000
Message-ID: <583993.r6099857573@nixpkgs.nixlore.dev>
In-Reply-To: <583993@nixpkgs.nixlore.dev>
References: <583993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583993#pullrequestreview-6099857573
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

For reference, because I had no clue what this was, here's the source of [`systemd-nspawn@.service`](https://github.com/systemd/systemd/blob/main/units/systemd-nspawn@.service.in).

Adding the forward-journal flag does take away all cgroup controllers from the payload subgroup(?) and add the socket's PID to the procs within the root group. This change puts them back and moves the socket PID into the supervisor subgroup, with the original container. So overall I believe this is correct, even if I don't see any particular documentation on what the `supervisor` subgroup actually implies.

I ran the test and it seems fine. So, LGTM.

Reviewed-by: GraysonTinker <GraysonTinker@users.noreply.github.com>
