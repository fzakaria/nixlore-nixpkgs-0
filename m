From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e57inspector, cloudcompare: VLM based screenshot checks
Date: Tue, 16 Jun 2026 09:59:07 +0000
Message-ID: <521089.c4717266120@nixpkgs.nixlore.dev>
In-Reply-To: <521089@nixpkgs.nixlore.dev>
References: <521089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521089#issuecomment-4717266120
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The two

> Dependencies (included in this PR), should be merged first

are in nixpkgs now, so I rebased. The tests still pass, so I'll merge them as the first experiment of this kind.

The functions I added are similarly general as the other NixOS VM test screenshot OCR functionality, so I invite others to try it out for their tests where OCR isn't good enough.

**For failures / difficult cases in other tests, or flakiness, please report in here.**

I also found that the Gemma4 model specifically which I'm using here has an `image token budget` parameter that maps to `llama.cpp`'s ` --image-max-tokens` flag. This is something we could tune if we find cases where the model is "too dumb" to understand a screenshot, trading off some computation time. Regarding choices on their values, Gemini claimed:

> 280 (Default): Best for general multimodal chat and basic UI reasoning.
> 70 or 140: Best for simple classification, captioning, or video processing where inference speed is prioritized over fine details.
> 560 or 1120: Best for OCR, document parsing, reading small text, or extracting complex charts.
