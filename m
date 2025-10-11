From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xen-guest-agent: service file has duplicate sections
Date: Sat, 11 Oct 2025 05:21:27 +0000
Message-ID: <450370.c3392927234@nixpkgs.nixlore.dev>
In-Reply-To: <450370@nixpkgs.nixlore.dev>
References: <450370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450370#issuecomment-3392927234
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is intended behaviour, I think. The systemd module ignores some configuration options in upstream systemd service files, notably everything in the `Install` section, which includes `wantedBy`. I am not sure why the module does that, but this is not a Xen issue, just a NixOS quirk you gotta get used to.

See the Xen dom0 module. We re-use the Xen systemd files there, but we have to manually add `wantedBy` for every single one of them.
