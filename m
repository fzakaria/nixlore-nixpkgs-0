From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test/login: Fix uaccess test.
Date: Mon, 24 Nov 2025 19:01:31 +0000
Message-ID: <453603.c3572275620@nixpkgs.nixlore.dev>
In-Reply-To: <453603@nixpkgs.nixlore.dev>
References: <453603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453603#issuecomment-3572275620
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this, when looking at https://github.com/systemd/systemd/pull/36444

The corresponding upstream commit (https://github.com/systemd/systemd/commit/c960ca2be1cfd183675df581f049a0c022c1c802) introduced a regression to one of my machines:

- Run `startx` on a tty
- Switch to a different tty
- Switch back
  - **REGRESSION** screen stays blank
- When trying to to switch to another tty again, chvt blocks until the startx process is killed

It looks like the test failures in NixOS were "fixed temporarily". I'm wondering where we are in resolving these permanently / investigating root causes. I've switched back to systemd 257 for now. Would be happy to help debug this.
