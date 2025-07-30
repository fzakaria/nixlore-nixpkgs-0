From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve `security.audit{,d}`
Date: Wed, 30 Jul 2025 16:41:16 +0000
Message-ID: <429553.c3137096037@nixpkgs.nixlore.dev>
In-Reply-To: <429553@nixpkgs.nixlore.dev>
References: <429553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429553#issuecomment-3137096037
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more thing that we didn't do in this PR due to mass rebuild but we do require to solve more race conditions :

We should move the service to use `Type=forking`. This requires a patch to the `audit` package as currently it's trying to create its PIDFile in `$out/var/run/audit.pid` which obviously doesn't work.

Reason why we need `Type=forking` is that  audit uses `fork()` to notify when the daemon is ready for traffic.   And things that order `After=auditd.service` will only get started once auditd is ready to process things.  with `Type=simple` things with `After=auditd.service` will start too soon. 

Otherwise things like https://github.com/systemd/systemd/blob/922885e0a5b729a3faaba35676b37013f323d309/units/systemd-update-utmp.service.in#L16 are racey.
