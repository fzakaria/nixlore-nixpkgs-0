From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openmpCheckPhaseHook: init
Date: Sat, 27 Jun 2026 11:36:05 +0000
Message-ID: <535725.c4817200883@nixpkgs.nixlore.dev>
In-Reply-To: <535725@nixpkgs.nixlore.dev>
References: <535725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535725#issuecomment-4817200883
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR was intended to catch *most* of the runaway `OMP_NUM_THREADS` situation. As part of that, i decided to remove all undocumented explicit definitions of `OMP_NUM_THREADS` as i suspected it was being copied around as a bandaid fix a lot, without real considerations being put in.

I also believe the default of 1 thread is sensible. It avoids a whole bunch of headaches of race conditions and other non-reproducible behavior.

> sometimes had in the past for specific kernels on some CPUs only manifested in parallel runs,

I don't think this is *ever* a useful indicator for builds done on hydra. This *may* be a useful indicator during testing/updating, fair.

Two threads are manageable by hydra. If you want two threads, open a PR (against staging-next) and review-request me, we can do that relatively quickly. Put a comment why, so the rationale is documented. But the default wherever there isn't an explicit number should be 1 i think.
