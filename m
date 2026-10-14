From: "baodrate" <baodrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/polkit: service restarts unnecessarily
Date: Wed, 14 Oct 2026 11:18:22 +0000
Message-ID: <571880.c6167132728@nixpkgs.nixlore.dev>
In-Reply-To: <571880@nixpkgs.nixlore.dev>
References: <571880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571880#issuecomment-6167132728
X-GitHub-Login: baodrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimward I think I described the issue poorly! (I've updated the original issue text a bit to make it more clear)

I understand the reason for the need to have polkit reload based on `/run/current-system/sw`. What I'm saying is that it should be a systemd *Reload* (i.e. a `SIGHUP`) rather than a *Restart*. Support for this was added to polkit relatively recently, which explains why it was a restart to begin with[^1]

[^1]: unless I'm missing some nuance in why it kept the restart trigger instead of moving it to the reload triggers
