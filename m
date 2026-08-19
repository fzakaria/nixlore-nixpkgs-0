From: "eskytthe" <eskytthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] rsyslog: fix imjournal invalidation reopen busy-loop
Date: Wed, 19 Aug 2026 20:00:06 +0000
Message-ID: <553906.r4976225756@nixpkgs.nixlore.dev>
In-Reply-To: <553906@nixpkgs.nixlore.dev>
References: <553906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553906#pullrequestreview-4976225756
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

**nixpkgs-review result**

``` 
nixpkgs-review pr 553906 --additional-package rsyslog.tests
...
4 packages built:
rsyslog rsyslog-light rsyslog.tests.nixos-rsyslogd.test1 rsyslog.tests.nixos-rsyslogd.test2
...
[nix-shell:~/.cache/nixpkgs-review/pr-553906-2]$ results/rsyslog-x86_64-linux/bin/rsyslogd -h
usage: rsyslogd [options]
use "man rsyslogd" for details. To run rsyslog interactively, use "rsyslogd -n"
to run it in debug mode use "rsyslogd -dn"
For further information see https://www.rsyslog.com/doc/

````


**Note**

Without this patch rsyslog will continuously use about 80% of one logical CPU (seen using the top command).

Patch tested on our own infrastructure ~ 200 NixOS hosts - runs well.

Reviewed-by: eskytthe <eskytthe@users.noreply.github.com>
