From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3Packages.llama-cloud: 0.1.45 -> 1.6.0; upgrade dependents; drop deprecated packages
Date: Sat, 14 Mar 2026 21:55:48 +0000
Message-ID: <499644.c4061492540@nixpkgs.nixlore.dev>
In-Reply-To: <499644@nixpkgs.nixlore.dev>
References: <499644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499644#issuecomment-4061492540
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, with all of the easier ones fixed, I've made this dependency tree of what's causing the remaining ones to fail:

A -> B = B depends on A

`llama-cloud` (0.1.46) -> `llama-cloud-services` (deprecated as of 26.05 in favor of `llama-cloud`) -> `llama-parse` (deprecated as of 26.05 in favor of `llama-cloud`) -> `llama-index-readers-llama-parse` (not deprecated, maybe should be?) -> `llama-index` (alive)

`llama-cloud` (0.1.35) -> `llama-index-indices-managed-llama-cloud` (deprecated as of 25.06 in favor of `llama-cloud-services`) -> `llama-index` (alive)

So it seems like the options here are either to keep the old version of `llama-cloud` to get those to build or wait for upstream to replace their reliance on deprecated packages. I'm going to look into filing an issue against `llama-index` to see how likely/soon that is.
