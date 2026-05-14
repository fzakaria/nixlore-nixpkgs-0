From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: don't leak occ commands to journal
Date: Thu, 14 May 2026 16:59:03 +0000
Message-ID: <515392.c4452824992@nixpkgs.nixlore.dev>
In-Reply-To: <515392@nixpkgs.nixlore.dev>
References: <515392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515392#issuecomment-4452824992
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@provokateurin so one option might be to propose having a mode in `occ` where it reads values e.g. from stdin rather than the cmdline (i.e. `occ config:set foo --from-stdin <<<"secret"`). That's not only the right fix for us, I'd argue that's something that's generally useful since cmdline of a process is often world-readable (the difference is that the systemd-run thing persists it and otherwise exfiltrating secrets from cmdline is highly timing-sensitive).
