From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS test framework: Add macOS VMs
Date: Wed, 30 Jul 2025 06:30:51 +0000
Message-ID: <429189.c3135018659@nixpkgs.nixlore.dev>
In-Reply-To: <429189@nixpkgs.nixlore.dev>
References: <429189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429189#issuecomment-3135018659
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @emilazy, thank you so much for your elaborate feedback.
I approached it from the test framework angle, so the actual macOS stuff is very proof of concept.

I'd adopted the qemu approach because I could reuse a working example, but I don't think it needs to be qemu.
The coupling with qemu doesn't seem all that bad. I added most of the qemu related options because having them seemed useful, not because the were required by the test framework. The test driver python code can be adjusted by subclassing `Machine` per virtualisation technology. (Something like #139788)



> only allows using macOS on two guest VMs simultaneously

I hope the Virtualization Framework has similar networking functionality or is compatible with qemu. I guess this is a good use case for mixing macOS and NixOS VMs: one or two client VMs, and however many application / backend / infra VMs.
(A true client OS. I suppose the irony of their marketing's appeal to creativity isn't lost on anyone.)

Both technologically and legally I suppose it would be simpler to start running BSDs using this, but those and macOS can both be done using code like this.
