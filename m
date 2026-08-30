From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: 9p -> virtiofs
Date: Sun, 30 Aug 2026 14:07:52 +0000
Message-ID: <552774.c5469160512@nixpkgs.nixlore.dev>
In-Reply-To: <552774@nixpkgs.nixlore.dev>
References: <552774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552774#issuecomment-5469160512
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  In the best case that I have benchmarked the test is almost 50% faster.

are these the numbers of the almost 50% faster test?

> `nixosTests.switchTest`
> Branch 	Mean [s] 	Min [s] 	Max [s] 	Relative
> `master` 	272.757 ± 2.953 	268.665 	279.877 	1.44 ± 0.02
> `virtiofs` 	189.598 ± 0.804 	188.175 	191.007 	1.00

It looks like this is ~30% faster, or is there data another faster measurement? Which leaves the question if this is a rare selected peak (becasuse the other tables are ~0% and ~8%) or what's the average/median improvement on the majority of tests?

This is still a great improvement.


> It even merged into NixOS and can be enabled with a single flag.
> 
> However only M3 and above support nested virtualisation.

It's slow unfortunately, but might influence more people towards using the nspawn based tests more where VMs are not really needed, which might be short-term annoying for people but long-term the right thing (as it would also greatly speed up such tests for everyone as a side-effect).

> I personally don't feel like keeping 9p around because of Darwin is worth it; given that on M3 you can just use the nested virt option.

There are people who use the tests on macOS and will not like it, but arguably improving the throughput for the much much bigger majority of NixOS users is very valuable.

It seems doable to implement either virtiofs for macOS in qemu or add another `Machine` backend for a virtualization.framework based driver that might be more compatible and faster on macOS than qemu afterall. (to be clear: to be done some time, not in this PR, by someone who needs/wants macOS, happy to support/drive that. It's a pity that so often the progress on linux means dropping compatibility for macOS again, but it's also clear that there are not too many advanced mac users who test NixOS)

That is all assuming that the performance improvement makes it worthwhile in a significant number of tests, which makes deciding that we can drop macOS compatibility easier the higher that number is.

It's also nice to see that it's a net line reduction.

According to the [survey results](https://nixos.org/surveys/community/2025/), there are multiple questions about macOS varying between 16% and 25%, so the number of mac users is not as small as i thought it would be before i looked into the results. However, the percentage of those who actually know about and use the linux-builder and then run NixOS tests will likely be another fraction of that.
