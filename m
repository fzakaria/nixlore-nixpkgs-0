From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: place globals first in rendered config
Date: Thu, 11 Jun 2026 19:33:03 +0000
Message-ID: <526068.c4684231955@nixpkgs.nixlore.dev>
In-Reply-To: <526068@nixpkgs.nixlore.dev>
References: <526068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526068#issuecomment-4684231955
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that patch turns the following:

```nix
settings = {
  lll = [
    { this = "that"; }
    { foo = "bar"; }
  ];
  mmm = "value";
  nnn = {
    key = "value";
  };
  ooo = [
    "value1"
    "value2"
  ];
  h = [
    true
    true
    true
  ];
  ppp = [
    1
    3
    3
  ];
  qqq = [
    { yeag = 6; }
    7
  ];
  rrr = "this space intentionally left blank";
};
```

into

```
h = yes yes yes
lll =
mmm = value
nnn =
ooo = value1 value2
ppp = 1 3 3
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

is the `lll =` and `nnn =` intended? you explicitly filter for it in `primitiveLinesFor` using `primitives == [ ]` (I verified using `builtin.trace` that `lll` and `nnn` are the only ones that have `primitives = []` in that test config)

also, I think we can safely remove `formatKeyValue`, as it's only used for `dovecot_{config,storage}_version` where it just serves as a passthrough to `primitiveLinesFor`

looks good besides that :)
