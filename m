From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/murmur: Reverse order of allowed address families
Date: Thu, 11 Sep 2025 10:45:56 +0000
Message-ID: <441983.r3210649253@nixpkgs.nixlore.dev>
In-Reply-To: <441983@nixpkgs.nixlore.dev>
References: <441983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441983#pullrequestreview-3210649253
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Built and tested by deploying to my aarch64-linux mumble server and talking between two clients.

---

At first I was concerned about unix sockets listed by lsof, but they seem to be there with and without the change. Not exactily sure what they are, but since they did not change it is probably fine. :)

```
# nix run nixpkgs#lsof -- -u murmur -a -U
COMMAND   PID   USER FD   TYPE             DEVICE SIZE/OFF NODE NAME
mumble-se 975 murmur  1u  unix 0x0000000000000000      0t0 7740 type=STREAM (CONNECTED)
mumble-se 975 murmur  2u  unix 0x0000000000000000      0t0 7740 type=STREAM (CONNECTED)
mumble-se 975 murmur  4u  unix 0x0000000000000000      0t0 8465 type=STREAM (CONNECTED)
mumble-se 975 murmur  5u  unix 0x0000000000000000      0t0 8466 type=STREAM (CONNECTED)
mumble-se 975 murmur  6u  unix 0x0000000000000000      0t0 8467 type=STREAM (CONNECTED)
mumble-se 975 murmur  7u  unix 0x0000000000000000      0t0 8468 type=STREAM (CONNECTED)
mumble-se 975 murmur  8u  unix 0x0000000000000000      0t0 8469 type=STREAM (CONNECTED)
mumble-se 975 murmur  9u  unix 0x0000000000000000      0t0 8470 type=STREAM (CONNECTED)
mumble-se 975 murmur 13u  unix 0x0000000000000000      0t0 8474 type=STREAM (CONNECTED)
mumble-se 975 murmur 14u  unix 0x0000000000000000      0t0 8475 type=STREAM (CONNECTED)
```

Reviewed-by: tnias <tnias@users.noreply.github.com>
