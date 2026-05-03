From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluetooth: add "auto" option to powerOnBoot for persisting power state
Date: Sun, 03 May 2026 09:24:16 +0000
Message-ID: <506168.c4365847043@nixpkgs.nixlore.dev>
In-Reply-To: <506168@nixpkgs.nixlore.dev>
References: <506168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506168#issuecomment-4365847043
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thinking further about the first item, it might prove more resilient to persist the state upon every single bluetooth state change immediately. This way we'll restore the "latest active state" even after a hard power failure that prevented a regular shutdown.

I think it's way overkill to be running three processes totalling to 15 MB of RAM just for saving one bit of information. Not even ALSA goes this further and the state of sound cards is more important and difficult to rebuild from scratch. I honestly prefer the previous solution.

No objections with converting the power state into an `rfkill block`.
