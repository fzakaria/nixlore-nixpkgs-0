From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: place globals first in rendered config
Date: Wed, 03 Jun 2026 01:12:19 +0000
Message-ID: <526068.r4414749549@nixpkgs.nixlore.dev>
In-Reply-To: <526068@nixpkgs.nixlore.dev>
References: <526068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526068#pullrequestreview-4414749549
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, you have only a single list item here. That’s not the case I‘m trying to communicate. This is what I’m imagining:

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

becomes

```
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

If you don’t want to implement it so that qqq orders like that, that‘s fine. That‘s probably a contrived scaneario which doesn’t happen in a real config. Though I would personally implement it like that so that the ordering is consistent according to the output data format. But the qqq case is what I mean by you have to interleave lists with non-list values. For this, you'll have to either unpack lists immediately in the attrset formatter and then sort their contents along with the rest of the attrset, or do the recursive filtered format like I originally suggested.

lll/ooo/ppp _should_ order like this, though. Lists expanding to k=v sequences or k=v1 v2 v3 should order among single k=v definitions, and lists of sections should order among sections, because it should be treated according to the output data format as opposed to the Nix data format. For this you can even keep your original code, but you have to special case lists behave one way or the other depending on their contents. What you have right now is most of the way there, you just have to change all isString to all isPrimitive (see below).

(Actually, thinking about this, how _does_ Dovecot treat the same key defined multiple times, the way we currently expand lists of numbers or paths etc.? It’s been a while since I looked at the Dovecot config format so I don’t remember if it has a special meaning other than just overwriting the previous value. If it doesn’t, then we should probably also change it to concatenate not only string values but all non-section values to get a reasonable behavior.)
