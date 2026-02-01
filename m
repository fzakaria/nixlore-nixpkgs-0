From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dysnomia: replace activation script
Date: Sun, 01 Feb 2026 12:26:09 +0000
Message-ID: <485919.c3830977390@nixpkgs.nixlore.dev>
In-Reply-To: <485919@nixpkgs.nixlore.dev>
References: <485919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485919#issuecomment-3830977390
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svanderburg with this PR we create `dysnomia.target` in the usual systemd location (`/etc/systemd/system/`), but we still have `/etc/systemd-mutable/system` listed as a systemd unit path. Services created in the mutable dir, can thus be wanted by  `dysnomia.target`.

AFAICT, this gives the same functionality that we had before?
