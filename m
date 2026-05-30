From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kilo: init at 7.3.40; kilocode-cli: drop package
Date: Sat, 30 May 2026 06:49:16 +0000
Message-ID: <515146.c4581999219@nixpkgs.nixlore.dev>
In-Reply-To: <515146@nixpkgs.nixlore.dev>
References: <515146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515146#issuecomment-4581999219
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime kilocode-cli is now at version 7.3.16.  In order to get this newest version on NixOS unstable, I am using following ugly hack...

```nix
(pkgs.writers.writeBashBin "kilocode-install-script" { } ''    
#!/usr/bin/env bash
exec ${pkgs.steam-run}/bin/steam-run ${pkgs.nodejs}/bin/npx --yes @kilocode/cli "$@"
       '')
```
