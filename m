From: "thelolcoder2007" <thelolcoder2007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lk-jwt-service: 0.4.4 -> 0.7.0
Date: Sun, 16 Aug 2026 19:11:53 +0000
Message-ID: <527590.c5309190941@nixpkgs.nixlore.dev>
In-Reply-To: <527590@nixpkgs.nixlore.dev>
References: <527590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527590#issuecomment-5309190941
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason this fails is that lk-jwt-service complains about the following:
```
LIVEKIT_FULL_ACCESS_HOMESERVERS environment variable must be set to the homeserver(s) you intend to serve — see README for guidance
```
This can be mitigated by the following dirty fix:
```nix
  systemd.services.lk-jwt-service.environment = {
    "LIVEKIT_FULL_ACCESS_HOMESERVERS" = "*";
  };
  ```
or whatever the user desires for the homeserver access variable.
Obviously this should be made an option under `services.lk-jwt-service`, should this be fixed properly.

The changelog mentions this as well.
