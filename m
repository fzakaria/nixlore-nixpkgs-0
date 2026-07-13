From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-swap: add `loadModels` option
Date: Mon, 13 Jul 2026 16:15:32 +0000
Message-ID: <541069.r4686582256@nixpkgs.nixlore.dev>
In-Reply-To: <541069@nixpkgs.nixlore.dev>
References: <541069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541069#pullrequestreview-4686582256
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks.
Since llama-swap is a generic AI proxy/lb I'm against having llama.cpp specific code acting in the llama-swap part, especially since the actual `services.llama-cpp` module has no equivalent.

I think this PR could be re-purposed to be within the `services.llama-cpp` module. You could make the pre-load target configurable so it could be put infront of `llama-swap.service`, maybe `wantedBy`. And with a proper pre-service oneshot job it shouldn't need `TimeoutStartSec = infinity` AFAICT
