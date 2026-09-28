From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] folly: disable failing test with gcc 16
Date: Mon, 28 Sep 2026 05:32:14 +0000
Message-ID: <567521.c5864080598@nixpkgs.nixlore.dev>
In-Reply-To: <567521@nixpkgs.nixlore.dev>
References: <567521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567521#issuecomment-5864080598
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For reference, apparently it still has some issues on aarch64-linux: https://hydra.nixos.org/build/346883626 (the other two platforms seem OK)

i can't reproduce this failure on my aarch64-linux hardware, unfortunately. the package builds fine on my nixos-running raspberry pi 5. it seems like the failing tests are all very subject to system load, though—things like timeouts and async. maybe a retry will fix it? i'll see if i can figure out how to disable these test timeouts (like we do with e.g. `mesonCheckPhase` normally), so that this becomes less fragile. (but later, i don't think i can investigate this further right now)
