From: "ChanningHe" <ChanningHe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: add docker to the path
Date: Thu, 10 Sep 2026 08:31:12 +0000
Message-ID: <561629.c5615597081@nixpkgs.nixlore.dev>
In-Reply-To: <561629@nixpkgs.nixlore.dev>
References: <561629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561629#issuecomment-5615597081
X-GitHub-Login: ChanningHe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching this, the missing docker CLI is real.

The root cause is one level deeper though: `ExecSearchPath` never affects `$PATH` on NixOS, since every unit already gets `Environment=PATH` from `enableDefaultPath`. So `git` and `bash` (terminal) are missing too, and the docker CLI is also needed when `dockerHost` is set because it honours
`DOCKER_HOST`.

As the fix replaces `ExecSearchPath` with `path` and touches the NixOS test, I've opened #561845  with the full change and credited you there. Happy to have you test it.
