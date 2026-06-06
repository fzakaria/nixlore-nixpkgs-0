From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: place globals first in rendered config
Date: Sat, 06 Jun 2026 14:53:17 +0000
Message-ID: <526068.c4639300985@nixpkgs.nixlore.dev>
In-Reply-To: <526068@nixpkgs.nixlore.dev>
References: <526068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526068#issuecomment-4639300985
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

phew,

```nix
{
  lll = [{ this = "that"; } { foo = "bar"; }];
  mmm = "value";
  nnn = { key = "value"; };
  ooo = ["value1" "value2"];
  ppp = [1 3 3];
  qqq = [{ yeag = 6; } 7];
  rrr = "this space intentionally left blank";
}
```

now correctly renders as:

```doveconf
mmm = value
ooo = value1 value2
ppp = 1
ppp = 3
ppp = 3
qqq = 7
rrr = this space intentionally left blank
lll {
  this = that
}
lll {
  foo = bar
}
nnn {
  key = value
}
qqq {
  yeag = 6
}
```
