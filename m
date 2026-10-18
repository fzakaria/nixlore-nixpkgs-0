From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/lk-jwt-service:_update_configuration_opti?= =?utf-8?q?ons_to_align_with_upst=E2=80=A6?=
Date: Sun, 18 Oct 2026 10:38:15 +0000
Message-ID: <548367.r5562457623@nixpkgs.nixlore.dev>
In-Reply-To: <548367@nixpkgs.nixlore.dev>
References: <548367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548367#pullrequestreview-5562457623
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Apart from the secret keys being hardcoded, which yes I was planning to fix in a followup PR, isn't it a freeform set? Just like RFC42 wants?

It is a freeform option, but there are also at least `LIVEKIT_URL`, `LIVEKIT_JWT_BIND` and `LIVEKIT_FULL_ACCESS_HOMESERVERS` which don't need to be as well as docs/types for all of them. This means we mirror upstream documentation and default with no apparent reason and risk it going out of sync.
IMO the entire `options` block in the environment submodule should be dropped, the only option that may have value is the list merging for `LIVEKIT_FULL_ACCESS_HOMESERVERS`, but I personally don't think that has enough value. Most users have a single homeserver and the other ones can just write a comma.

---

In general the nixos test should be updated to the new module, however this PR even breaks the test's eval, because it sets `port` and therefore `LK_JWT_PORT` to a number and systemd expects a string.

I would do something like https://github.com/rntpts/nixpkgs/commit/31348b1aea12a8b24afed6841d0f512fbe65ee50
