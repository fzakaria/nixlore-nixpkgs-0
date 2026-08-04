From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: 15 -> 16
Date: Tue, 04 Aug 2026 15:04:13 +0000
Message-ID: <537781.c5180889309@nixpkgs.nixlore.dev>
In-Reply-To: <537781@nixpkgs.nixlore.dev>
References: <537781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537781#issuecomment-5180889309
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > This is only failing on `staging`right?
> > 
> > 
> > Not even `staging`, it only fails with GCC 16 and we haven't merged this PR yet. There's a [`wip-gcc-16` branch in Nixpkgs](https://github.com/nixos/nixpkgs/tree/wip-gcc-16) with a bunch of the fixes for GCC 16 and it fails there, which is what those Hydra logs are from (https://hydra.nixos.org/job/nixpkgs/gcc-16/onnxruntime.x86_64-linux) (I've also run it locally several times and it fails reliably). I think we're hoping to ship this in one of the next couple staging-next cycles, but that's liable to change depending on the state of things. I'm just looking at onnxruntime in particular since it blocks Firefox, which is rather important (and a channel blocker for when this _eventually_ should make it's way to nixpkgs-unstable).
> 
> Oh I see. Let's see if the latest version helps with that: #547208

Unfortunately, it doesn't look like it. Just picked that update onto `wip-gcc-16` and the same three tests are still failing: [onnxruntime-1.28.0.log](https://github.com/user-attachments/files/30709282/onnxruntime-1.28.0.log)
