From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: add mail-sender options and service
Date: Wed, 18 Nov 2026 08:06:36 +0000
Message-ID: <589462.c6972781643@nixpkgs.nixlore.dev>
In-Reply-To: <589462@nixpkgs.nixlore.dev>
References: <589462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589462#issuecomment-6972781643
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I concur with this. While the others may not be dynamic, I'm not seeing any reason this can't be. Dynamic should be preferred in my opinion.

Fair enough, I'll make that change.

> @nullcubee "Fixed" the maintainer situation 🙈

lol, my apologies, somehow missed you on the package.

> Work with upstream and figure out a solution for supplying `mail_password` and `token` in an ideally https://systemd.io/CREDENTIALS/ compatible way. (preferred)

I dug around in the kanidm issues and there are already a couple open issues that propose this or similar that would fix our problems:
1. https://github.com/kanidm/kanidm/issues/4564
2. https://github.com/kanidm/kanidm/issues/4648

***

I also realized they have a [reference systemd service](https://github.com/kanidm/kanidm/blob/master/platform/opensuse/kanidm-mail-sender.service) in which they use `LoadCredential` for the config file, but I don't think the way they have it set up via the environment actually works from my brief testing on the command line, so I'll stick to @herbetom's example.
