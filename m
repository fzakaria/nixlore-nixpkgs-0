From: "alsvartr" <alsvartr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cifs-utils: can't mount as user with credentials
Date: Wed, 17 Sep 2025 19:02:33 +0000
Message-ID: <443512.c3304218365@nixpkgs.nixlore.dev>
In-Reply-To: <443512@nixpkgs.nixlore.dev>
References: <443512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443512#issuecomment-3304218365
X-GitHub-Login: alsvartr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to solve this by rebuilding cifs-utils with libcap_ng:

```
inputs: final: prev:

{
  cifs-utils = prev.cifs-utils.overrideAttrs (oldAttrs: {
    buildInputs = (final.lib.filter (x: x != prev.libcap) (oldAttrs.buildInputs or [ ]))
      ++ [ final.libcap_ng ];
  });
}
```
