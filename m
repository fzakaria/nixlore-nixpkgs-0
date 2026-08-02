From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Sun, 02 Aug 2026 21:27:51 +0000
Message-ID: <535319.c5160420936@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#issuecomment-5160420936
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit what I think is a startup race with `autoUpdateService = true` on a fresh install (so no `/var` directories).

On the first activation, crowdsec-setup and crowdsec-update-hub started at the same time. Both use DynamicUser=true and share StateDirectory=crowdsec, and they failed with:

```
Error: while setting up trace directory: mkdir /var/lib/crowdsec/data/trace: permission denied
mkdir: cannot create directory '/var/lib/crowdsec/data': Permission denied
```

Making crowdsec-update-hub run after/require setup fixed the race locally. There might also be a problem with multiple dynamic user units writing to the same state directory, because making an explicit user and having them all use it fixed the permissions.

If you've tested this on a completely clean install I'm very confused why this would only be happening to me, but it's been a consistent issue.
