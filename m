From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 25 Mar 2026 22:27:09 +0000
Message-ID: <446307.c4130238366@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4130238366
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gaelj but regarding the `cscli hubtest list`:
> ⚠️ most of cscli hubtest commands are expected to be run from the root directory of the hub. A git clone of this repository is the easier way to work ⚠️

This should be fixed now. The issue was, that your current directory where you called `cscli` was ignored, which is set to `/` per default due to `systemd-run`. However, I'm getting
```
Error: cscli hubtest list: unable to load hubtest: can't find crowdsec binary: exec: "crowdsec": executable file not found in $PATH
```
now ._. do you get that as well?
I'm also thinking to *not* let the `cscli`-wrapper use the current working directory because if you're in a directory with restricted permissions, nothing will be printed out which might be confusing for the user.

Another solution would be, to provide the `--hub` argument if you call `cscli hubtest`: `cscli hubtest --hub /var/lib/crowdsec/data/hub`

**EDIT:**

Hm... now that I think about it. It might be worth to set `/var/lib/crowdsec/data/hub` as the work-directory. I don't see any disadvantages except when the user gets the idea to change the `data_dir` in the config file to something else.
