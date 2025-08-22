From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.certmgr.{command,systemd}: fix tests
Date: Fri, 22 Aug 2025 13:54:48 +0000
Message-ID: <435141.c3214464420@nixpkgs.nixlore.dev>
In-Reply-To: <435141@nixpkgs.nixlore.dev>
References: <435141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435141#issuecomment-3214464420
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't actually use any of this + don't really understand how things work either, I was just looking for a fun challenge to dig into; motivated by monkey brain "make ci green"

I briefly considered only defining the auth_key stuff and merging it with the defaults (2x `runCommand` + the jq banger `jq -s '.[0] * .[1]' a b` but that didn't seem worth it in the end when the default cfssl config looks like this:

```
❯ nix run nixpkgs#cfssl print-defaults config
{
    "signing": {
        "default": {
            "expiry": "168h"
        },
        "profiles": {
            "www": {
                "expiry": "8760h",
                "usages": [
                    "signing",
                    "key encipherment",
                    "server auth"
                ]
            },
            "client": {
                "expiry": "8760h",
                "usages": [
                    "signing",
                    "key encipherment",
                    "client auth"
                ]
            }
        }
    }
}
```
