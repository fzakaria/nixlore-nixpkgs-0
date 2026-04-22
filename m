From: "choreutes" <choreutes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vikunja: add user/group, allow secret management
Date: Wed, 22 Apr 2026 09:41:09 +0000
Message-ID: <499488.c4295161141@nixpkgs.nixlore.dev>
In-Reply-To: <499488@nixpkgs.nixlore.dev>
References: <499488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499488#issuecomment-4295161141
X-GitHub-Login: choreutes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be a little off-topic here, but having a static user could also help in communicating with external databases (e.g. mysql). I'm trying to setup vikunja on my server this way because there is a mysql instance running anyway and I can't get the CLI to setup a user for me (`vikunja user list` or `vikunja user create`).

- If I run the command under my normal user then it can't access the state directory under `/var/lib/vikunja` because systemd relocates that to `/var/lib/private/vikunja` owned by `nobody:nogroup` which my user can't access.
- If I run the command as root then it can't access the mysql database anymore since it is trying to socket authenticate the mysql user `vikunja` which `root` does not qualify for.

I didn't manage yet to run the command as the temporary systemd user because I frankly don't know enough about systemd to pull that off. Thus a static user would make things at least more accessible. This i roughly where I'm at, see also the discourse discussion above. If there is a way to make this work without changing the package then all the better, any help is appreciated!
