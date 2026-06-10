From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.11] forgejo-lts: 11.0.14 -> 11.0.15, forgejo: 15.0.2 -> 15.0.3
Date: Wed, 10 Jun 2026 12:43:49 +0000
Message-ID: <530288.c4670310633@nixpkgs.nixlore.dev>
In-Reply-To: <530288@nixpkgs.nixlore.dev>
References: <530288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530288#issuecomment-4670310633
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just for understanding, why can't we use the label/bot-based backport in this case?

`git` will complain about a merge-conflict, caused by `lts = true` on 25.11 but `lts = false` on unstable. If there would be a newline between `vendorHash` and `lts`, this would not happen, since `git` would no longer consider it part of the same hunk.

See https://github.com/NixOS/nixpkgs/pull/514734#issuecomment-4345260634, #519454 and [https://matrix.to/#/!SKdHMlRRyoAhQyltdC:robins.wtf/$wVjEfIII-h_Qqa0pBQvmrDogD5aM4Dji1S9rgG-VVzs](https://matrix.to/#/!SKdHMlRRyoAhQyltdC:robins.wtf/$wVjEfIII-h_Qqa0pBQvmrDogD5aM4Dji1S9rgG-VVzs?via=robins.wtf&via=matrix.org&via=indeednotjames.com).
