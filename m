From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx-lm: enable on linux
Date: Wed, 14 Jan 2026 01:28:07 +0000
Message-ID: <479853.c3747279754@nixpkgs.nixlore.dev>
In-Reply-To: <479853@nixpkgs.nixlore.dev>
References: <479853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479853#issuecomment-3747279754
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `./result/bin/mlx_lm.generate --prompt "How tall is Mt Everest?"` runs forever for me, were you able to run any llm on this?

It finally finished:
```
❯ ./result/bin/mlx_lm.generate --prompt "How tall is Mt Everest?"
config.json: 1.12kB [00:00, 5.29MB/s]                                                                                                                                                         | 0/6 [00:00<?, ?it/s]
tokenizer_config.json: 54.6kB [00:00, 56.9MB/s]██▌                                                                                                                                    | 1/6 [00:00<00:00,  5.45it/s]
model.safetensors.index.json: 45.7kB [00:00, 81.0MB/s]
special_tokens_map.json: 100%|█████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 296/296 [00:00<00:00, 4.31MB/s]
tokenizer.json: 100%|██████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 17.2M/17.2M [00:01<00:00, 16.3MB/s]
model.safetensors: 100%|███████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 1.81G/1.81G [01:07<00:00, 26.8MB/s]
Fetching 6 files: 100%|███████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 6/6 [01:07<00:00, 11.29s/it]
==========tensors: 100%|████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 1.81G/1.81G [01:07<00:00, 108MB/s]
Mt. Everest is approximately 8,848 meters (29,029 feet) tall.
==========
Prompt: 41 tokens, 0.014 tokens-per-sec
Generation: 19 tokens, 0.013 tokens-per-sec
Peak memory: 1.842 GB
fish: Job 1, './result/bin/mlx_lm.generate --…' terminated by signal SIGSEGV (Address boundary error)
```
