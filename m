From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pinchflat: add option to override timeZone
Date: Tue, 14 Oct 2025 05:56:54 +0000
Message-ID: <443248.c3400229663@nixpkgs.nixlore.dev>
In-Reply-To: <443248@nixpkgs.nixlore.dev>
References: <443248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443248#issuecomment-3400229663
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I personally think that not setting `TZ` if `config.time.timeZone` is unset is slightly better as we're not duplicating the default that already lives in the pinchflat repo, altough that's more personal style and I don't know if NixOS has any guidelines about this.

Ah, sorry, I should have been clearer: what I had in mind was not 

```nix
Environment = [
  "TZ=${if (!isNull cfg.timeZone) then cfg.TimeZone else "UTC"}"
  ...
];
```

but instead 


```nix
Environment = [
  ...
] + lib.optional (!isNull cfg.timeZone) "TZ=${cfg.timeZone}"
```

which would prevent usage of the `null` value, and let pinchflat handle the default case.
