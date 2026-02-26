From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Connection to the local host terminated.
Date: Thu, 26 Feb 2026 22:45:42 +0000
Message-ID: <493934.c3969677583@nixpkgs.nixlore.dev>
In-Reply-To: <493934@nixpkgs.nixlore.dev>
References: <493934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493934#issuecomment-3969677583
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So `container-shell@.service` sets `PAMName=login` hence it's (trying) to load the `login` config that loads `lastlog2`

I guess the `login` binary itself has no problem loading it; as `login` itself links against `libpam` directly.  But systemd does not; it goes through dlopen; hence running into the problem
