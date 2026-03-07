From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qman: init at 1.5.1
Date: Sat, 07 Mar 2026 03:50:01 +0000
Message-ID: <434438.c4015454722@nixpkgs.nixlore.dev>
In-Reply-To: <434438@nixpkgs.nixlore.dev>
References: <434438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434438#issuecomment-4015454722
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated #496407 to account for the differences between my original version and this PR. My updated version is similar to this PR except it uses `versionCheckHook`, it properly spits out the test dependencies, it removes the installed sample config file (because it would be non-editable and so its presence breaks the ability to use `/etc/xdg/qman/qman.conf` and also changes some of the settings away from the documented defaults), it uses `/usr/bin/open` on darwin instead of using `xdg-utils`, and it also puts the correct paths into the manpage instead of claiming to be using `/run/current-system/sw/bin`. I skipped editing `doc/TROUBLESHOOTING.md` as the `/usr/bin` references there are just example configuration values. I also skipped setting `propagatedUserEnvPkgs` as this PR does since the default config values are absolute paths rather than relying on `PATH`. I also added the two maintainers from this PR into my version.

If you like my changes, it doesn't matter to me whether you copy them into this PR or close it in favor of my PR (though if you copy it into this one you should remember to update the PR title for the version update). If you disagree with any of the changes just let me know.
