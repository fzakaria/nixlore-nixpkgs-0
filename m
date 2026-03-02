From: "mbrcknl" <mbrcknl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: Strips SSH_AUTH_SOCK from the environment passed to SSH
Date: Mon, 02 Mar 2026 13:42:51 +0000
Message-ID: <495798.c3984488732@nixpkgs.nixlore.dev>
In-Reply-To: <495798@nixpkgs.nixlore.dev>
References: <495798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495798#issuecomment-3984488732
X-GitHub-Login: mbrcknl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent changes to sanitise the environment in nixos-rebuild-ng appear to strip `SSH_AUTH_SOCK` from the environment passed to `ssh`. The workaround I'm using is to pass it via `NIX_SSHOPTS`, e.g.:
```
NIX_SSHOPTS="-o IdentityAgent=$SSH_AUTH_SOCK" nixos-rebuild switch --target-host ...
```

If that works for you, it might be worth updating the title of the issue to something like "nixos-rebuild-ng: Strips SSH_AUTH_SOCK from the environment passed to SSH".
