From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: Add ConditionPathExists to autoscrub
Date: Tue, 08 Sep 2026 21:21:16 +0000
Message-ID: <557282.c5592035398@nixpkgs.nixlore.dev>
In-Reply-To: <557282@nixpkgs.nixlore.dev>
References: <557282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557282#issuecomment-5592035398
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`RequiresMountFor` just tries to match all parts of the path as a unit, and adds the ones it finds](https://github.com/systemd/systemd/blob/3b2900f0508b4875a53e412bd02fd12b80eaf215/src/core/unit.c#L1558-L1611). The provided path can be a dir, a file, or probably even some non-existent path (although that last one is a guess).

Maybe using `AssertPathExists` instead would be better, so the unit fails when misconfigured?
