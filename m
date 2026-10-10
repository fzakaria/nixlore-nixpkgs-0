From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bind: use service type notify-reload, always restart
Date: Sat, 10 Oct 2026 22:52:44 +0000
Message-ID: <568072.c6103045445@nixpkgs.nixlore.dev>
In-Reply-To: <568072@nixpkgs.nixlore.dev>
References: <568072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568072#issuecomment-6103045445
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Restart=` changes the restart behavior if the service exits. `notify-reload` as service type changes how it is communicates with systemd about reloading (or unit state in general). Upgrades are entirely unrelated (stc still stops and starts the unit when switching generations) and reloading worked before using `ExecReload=`.
