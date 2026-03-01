From: "queeup" <queeup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: restic: --no-cache option is not working
Date: Sun, 01 Mar 2026 08:13:54 +0000
Message-ID: <475016.c3979468728@nixpkgs.nixlore.dev>
In-Reply-To: <475016@nixpkgs.nixlore.dev>
References: <475016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475016#issuecomment-3979468728
X-GitHub-Login: queeup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can make these two value force to empty value prevent prevent cache directory create. 
```nix
{ lib };
{
  systemd.services."restic-backups-myhost" = {
    environment = { RESTIC_CACHE_DIR = lib.mkForce ""; };
    serviceConfig = { CacheDirectory = lib.mkForce ""; };
  };
}
```
