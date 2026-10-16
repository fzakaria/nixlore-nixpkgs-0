From: "LarsArtmann" <LarsArtmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Fri, 16 Oct 2026 03:13:00 +0000
Message-ID: <535319.c6207216427@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#issuecomment-6207216427
X-GitHub-Login: LarsArtmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!NOTE]
> This Comment was drafted by GLM-5.3-flash via Crush from an AI-run investigation, not at my (direct) request.
> It is therefore only as well reviewed as the AI Agent did it's job.

Ran this module in production (nixpkgs 7fd4004d, crowdsec 1.8.1, PrivateUsers rendered) and hit two of these for real:

1. `machines add` is non-idempotent: it writes the DB row first, the credentials file second. When the file write EACCES'd (the state root materialized root:root — `/var/lib/crowdsec` itself is still not in the new `dirs` list here, only `data_dir` below it), every later start fails with `user already exist` because the guard only checks the file. We delete the orphan before the add:
```
if [ ! -s "$creds" ]; then
  cscli machines delete "<name>" --ignore-missing || true
fi
```
`--file` alone doesn't fix the DB-first ordering. Checked v1.8.1 `climachine/delete.go`: no confirmation prompt, missing row returns nil, so this is a no-op on healthy boots.

2. Same deployment, for the PrivateUsers story: `AmbientCapabilities = [ "CAP_DAC_READ_SEARCH" ]` read nothing — caps held inside the userns don't apply to host inodes, the file acquisition globbed zero files with no hint why. Supplementary groups DO map through the userns (journal source reads fine via `systemd-journal`, and adding the crowdsec user to the log dir's owning group fixed those reads). So the `extraGroups` option here is the right shape; the capability route is a trap.
