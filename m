From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pihole-ftl: deletion service creates corrupt sqlite database
Date: Fri, 08 Aug 2025 18:51:04 +0000
Message-ID: <431856.c3169002815@nixpkgs.nixlore.dev>
In-Reply-To: <431856@nixpkgs.nixlore.dev>
References: <431856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431856#issuecomment-3169002815
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now you can try patching the deleter script like so:

```nix
  systemd.services.pihole-ftl-log-deleter.script =
    let
      cfg = config.services.pihole-ftl;
      database = "${cfg.stateDirectory}/pihole-FTL.db";
    in lib.mkBefore ''
      if [ ! -f "${database}" ]; then
        exit 0;
      fi
    '';
```
