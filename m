From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/lk-jwt-service:_update_configuration_opti?= =?utf-8?q?ons_to_align_with_upst=E2=80=A6?=
Date: Tue, 04 Aug 2026 02:48:34 +0000
Message-ID: <548367.r4850143424@nixpkgs.nixlore.dev>
In-Reply-To: <548367@nixpkgs.nixlore.dev>
References: <548367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548367#pullrequestreview-4850143424
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> I never got a notification for your original issue, 

That is because you never got pinged, lol. `@Quadratical` was tagged instead. Now for a little extension of the review by @Henry-Hiles:

I am not sure to what extent this change is needed or even any good. In my honest opinion, the way it worked before with the `LoadCredential` systemd attribute is superior, as the consumer of the module does not have to think about ownership of the file anymore (as long as it is not world-readable that is). I am all for adding an `environmentFile` option, but I am not fan of renaming the settings for the sake of allowing freeform settings. If we are taking the time to refactor this (and introduce a breaking change), we may look at a better way of doing this, as suggested before by a committer, can be found in the diff of a PR I made a while earlier: https://github.com/NixOS/nixpkgs/pull/527698/changes.
