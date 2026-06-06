From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.6.1 -> 1.7.0
Date: Sat, 06 Jun 2026 08:02:15 +0000
Message-ID: <525790.c4637899555@nixpkgs.nixlore.dev>
In-Reply-To: <525790@nixpkgs.nixlore.dev>
References: <525790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525790#issuecomment-4637899555
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm looking at this now and Hydra hasn't tried to rebuild.

We can see that [it built 1.7.0 successfully on x86-64](https://hydra.nixos.org/job/nixos/unstable/nixpkgs.matrix-tuwunel.x86_64-linux#tabs-status), but [it timed out after 4h on aarch64](https://hydra.nixos.org/job/nixos/unstable/nixpkgs.matrix-tuwunel.aarch64-linux#tabs-status).  It was building 1.6.1 successfully in about 30min and I have no reason to expect it would need significantly longer for 1.7.0.

I am mildly tempted to disable the tests on aarch64.  Presumably the thing that's hanging is tuwunel's built-in smoke tests, but we already exercise that with NixOS tests that run the server.  I also don't know why the smoke tests would be behaving differently on hydra than on my laptop.
