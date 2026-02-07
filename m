From: "player131007" <player131007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixbld wrong UID assignment according to login.defs
Date: Sat, 07 Feb 2026 15:10:48 +0000
Message-ID: <487759.c3864672463@nixpkgs.nixlore.dev>
In-Reply-To: <487759@nixpkgs.nixlore.dev>
References: <487759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487759#issuecomment-3864672463
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your `login.defs` is the problem here. By default, NixOS sets `UID_MAX` to 29999 (among other options).

Check your config's `environment.etc."login.defs"` with `nixos-rebuild repl`:
```
nix-repl> config.environment.etc."login.defs".source.outPath
"/nix/store/5zmv4ibcliwj50x5jiyb7lky0pgb7y6y-login.defs"
```
```
> cat /nix/store/5zmv4ibcliwj50x5jiyb7lky0pgb7y6y-login.defs
DEFAULT_HOME yes
ENCRYPT_METHOD YESCRYPT
GID_MAX 29999
GID_MIN 1000
SYS_GID_MAX 999
SYS_GID_MIN 400
SYS_UID_MAX 999
SYS_UID_MIN 400
TTYGROUP tty
TTYPERM 0620
UID_MAX 29999
UID_MIN 1000
UMASK 077
```
