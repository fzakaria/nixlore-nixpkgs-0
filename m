From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/papra: Improve module definition; Harden systemd service
Date: Sat, 22 Aug 2026 17:36:19 +0000
Message-ID: <550771.c5381713353@nixpkgs.nixlore.dev>
In-Reply-To: <550771@nixpkgs.nixlore.dev>
References: <550771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550771#issuecomment-5381713353
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably reasonable to do a best effort attempt at parsing, and then just leave it in the user's hand if they need something too specialized.

As far as i can see, any paths starting with `file:./` can be ignored, any paths starting with `file:/` can be assumed absolute and added, `file::memory:` can be ignored. If it goes outside those cases, just leave it to the user to set `systemd.services.papra.serviceConfig.ReadWritePaths` themselves. According to https://github.com/papra-hq/papra/issues/764, there are no DBMS urls to be handled atm. Make a note about it in the option description maybe.
