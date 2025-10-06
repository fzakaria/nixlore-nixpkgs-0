From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic-greeter: add cosmic-randr to PATH; nixos/cosmic-greeter: install cosmic-comp by default
Date: Mon, 06 Oct 2025 17:10:07 +0000
Message-ID: <448844.c3372895536@nixpkgs.nixlore.dev>
In-Reply-To: <448844@nixpkgs.nixlore.dev>
References: <448844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448844#issuecomment-3372895536
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~The error logs are not saying much~~, so I read the diff between alpha 7 and the beta, and found a missing directory and hardcoded path for orca (which are probably unrelated to this issue, but decided to fix it here). After some further look at how it is packaged for pop, I found that the cosmic-greeter user needs to be in the video group, so I added it. Can you see if it fixes the issue?

Actually after reading it again, `Unable to become drm master` might be related to `cosmic-greeter` user not being in `video` group, so that should fix it? not sure
