From: "sebastianpetrovski" <sebastianpetrovski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] litellm: 1.80.0 -> 1.81.14
Date: Sun, 22 Mar 2026 10:37:49 +0000
Message-ID: <497015.c4105972681@nixpkgs.nixlore.dev>
In-Reply-To: <497015@nixpkgs.nixlore.dev>
References: <497015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497015#issuecomment-4105972681
X-GitHub-Login: sebastianpetrovski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the log — I noticed I mistakenly hadn’t pushed my latest follow-up commit when you ran this.

Your run used `fe52420740e...`; the offline tokenizer-cache fix is in `b0234de47`, which is now pushed.

That commit seeds `cl100k_base.tiktoken` in `ExecStartPre` and sets `CUSTOM_TIKTOKEN_CACHE_DIR`, so LiteLLM startup no longer depends on downloading from `openaipublic.blob.core.windows.net`.

Could you rerun `nixpkgs-review pr 497015 --package nixosTests.litellm` on the updated head?
