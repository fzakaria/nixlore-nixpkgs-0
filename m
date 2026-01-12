From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: Add option `randomizedOffset`
Date: Mon, 12 Jan 2026 21:10:29 +0000
Message-ID: <478737.c3740501587@nixpkgs.nixlore.dev>
In-Reply-To: <478737@nixpkgs.nixlore.dev>
References: <478737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478737#issuecomment-3740501587
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand the sentiment. My arguments:
- you have to know where to set the option: there is both the service and the timer. 
- currently it's a bit of a hassle to get the name of timers and services. If it is intended to manipulate the systemd attrs directly, I'd vote for readonly options[^1].
- note that without this option, it is really not possible to have multiple borg jobs running with systemd's `@weekly`/`@daily` markers reliably

[^1]: IMHO they are used way too seldom in modules and you have to throw magic strings around.
