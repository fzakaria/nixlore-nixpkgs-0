From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 25 Mar 2026 12:00:30 +0000
Message-ID: <446307.c4126026090@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4126026090
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `cscli hubtest list` Error: cscli hubtest list: unable to load hubtest: while creating data dir: mkdir /.cache: read-only file system

According to the official [hub repository](https://github.com/crowdsecurity/hub?tab=readme-ov-file#testing--continuous-integration).

> cscli provides a hubtest sub-command to help contributors to create tests for parsers and scenarios.
> ⚠️ most of cscli hubtest commands are expected to be run from the root directory of the hub. A git clone of this repository is the easier way to work ⚠️

So I don't know if this is really needed. It's still weird though, that it tries to create a `.cache` directory in the **root directory**?

**EDIT:**

Hm... I think the main issue is, that `cscli` here is using `systemd-run` which is... making things weird.
Man, I think the easiest "solution" here would be to remove `DynamicUser`... because if the user wants to interact with it... then it doesn't really make sense to isolate the "crowdsec-environment" from the user I think. What are your thoughts?

**EDIT 2:**
Wait but it used to work with gaelj's crowdsec module... so I'll take a look there.
**EDIT 3:**
Ok, so basically we are mapping `/var/lib/(private/)crowdsec/hub/.cache` to `/.cache` in the isolated environment. I'd prefer to have `cscli` work correctly (if I find a way). Otherwise... well, this little trick has to be used then.
