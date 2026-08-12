From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/getty: remove dash from closure if autologinOnce is disabled
Date: Wed, 12 Aug 2026 10:15:50 +0000
Message-ID: <550137.c5265372213@nixpkgs.nixlore.dev>
In-Reply-To: <550137@nixpkgs.nixlore.dev>
References: <550137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550137#issuecomment-5265372213
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## autologin (multiple):

ExecStart:
```
[ "" "/nix/store/4235prclh3wvcqzri7hxssb47i6d444j-util-linux-2.42.2-bin/bin/agetty --login-program /nix/store/jq73gpyxmwx3s8xbw85m4fn0p49xz8ca-shadow-4.19.4/bin/login --issue-file /etc/issue:/etc/issue.d:/run/issue:/run/issue.d --autologin alice --noclear --keep-baud %I 115200,38400,9600 $TERM" ]
```

## autologinOnce

ExecStart:
```
[ "" "/nix/store/bw6xj0xz0s3azxjhrd4f796y76xagixa-autologin-once/bin/autologin-once" ]
```

Script:
```sh
#!/nix/store/7ik8057hajl6vq9j40h3jracxjn0bb5x-bash-5.3p15/bin/bash
set -o errexit
set -o nounset
set -o pipefail

export PATH="$PATH"

autologged="/run/agetty.autologged"
if test "$TTY" = tty1 && ! test -f "$autologged"; then
  touch "$autologged"
  exec /nix/store/4235prclh3wvcqzri7hxssb47i6d444j-util-linux-2.42.2-bin/bin/agetty --login-program /nix/store/jq73gpyxmwx3s8xbw85m4fn0p49xz8ca-shadow-4.19.4/bin/login --issue-file /etc/issue:/etc/issue.d:/run/issue:/run/issue.d --noclear --keep-baud "$TTY" 115200,38400,9600 "$TERM" --autologin alice
fi
exec /nix/store/4235prclh3wvcqzri7hxssb47i6d444j-util-linux-2.42.2-bin/bin/agetty --login-program /nix/store/jq73gpyxmwx3s8xbw85m4fn0p49xz8ca-shadow-4.19.4/bin/login --issue-file /etc/issue:/etc/issue.d:/run/issue:/run/issue.d --noclear --keep-baud "$TTY" 115200,38400,9600 "$TERM"
```

## no autologin:

ExecStart:
```
[ "" "/nix/store/4235prclh3wvcqzri7hxssb47i6d444j-util-linux-2.42.2-bin/bin/agetty --login-program /nix/store/jq73gpyxmwx3s8xbw85m4fn0p49xz8ca-shadow-4.19.4/bin/login --issue-file /etc/issue:/etc/issue.d:/run/issue:/run/issue.d --noclear --keep-baud %I 115200,38400,9600 $TERM" ]
```
