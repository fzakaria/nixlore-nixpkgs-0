From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxPackages.nvidiaPackages: fetch open kernel module sources from NVIDIA, move nvidia-modprobe into nvidiaPackages
Date: Tue, 29 Sep 2026 15:12:38 +0000
Message-ID: <566223.c5893063433@nixpkgs.nixlore.dev>
In-Reply-To: <566223@nixpkgs.nixlore.dev>
References: <566223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566223#issuecomment-5893063433
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly I'm concerned this will cause accidents during upgrades, since mistakes with the hashes won't show up until the source is removed from the store. I've made that mistake once before.
And since this uses postFetch any answer using general tooling will be wrong. 

Two options I can see:
- defining a test that always forces a fetch regardless of store state, and checks the hash. Not helped by the fact that automated testing of the nvidia drivers is kind of broken at the moment.
- Defining a switch to allow the user to fetch from nvidia, and making it a binary choice rather than trying to fit both in a single fetcher.

TLDR: I'm not sure the maintenance overhead (and nonstandard behavior) are worth the ability to potentially fall back.
