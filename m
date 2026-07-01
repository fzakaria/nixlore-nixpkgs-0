From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: replace gnu parallel with xargs for paralellism
Date: Wed, 01 Jul 2026 15:39:03 +0000
Message-ID: <537418.r4610616999@nixpkgs.nixlore.dev>
In-Reply-To: <537418@nixpkgs.nixlore.dev>
References: <537418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537418#pullrequestreview-4610616999
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a good replacement for gnu `parallel`, but according to Gemini, due to the nature of LLM models being large files, downloads are largely network and disk IO bound, so downloading multiple models in parallel isn't likely to help much, and could even cause congestion, making things worse.

So it seems that I may have made a mistake making this parallel in the first place, and it may be better to remove `-P` from `xargs`. What do you think? Is the AI right, or is parallel downloading still beneficial for some other reason?
