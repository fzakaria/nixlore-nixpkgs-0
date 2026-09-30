From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchcodec: 0.16.0 -> 0.17.0
Date: Wed, 30 Sep 2026 18:18:19 +0000
Message-ID: <568668.c5917108410@nixpkgs.nixlore.dev>
In-Reply-To: <568668@nixpkgs.nixlore.dev>
References: <568668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568668#issuecomment-5917108410
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the report against Hydra’s existing failures. These look unrelated to the Torchcodec update:

- **Aider:** LiteLLM 1.102.1 added `VectorStoreSearchError`, which Aider’s exception table rejects. Same failure as [#568471](https://github.com/NixOS/nixpkgs/pull/568471#issuecomment-5903704367); needs an Aider patch.
- **vLLM / TorchRL / KServe:** blocked by [XGrammar’s GCC 16 `array-bounds` warning](https://hydra.nixos.org/build/347794610/step/2/log/raw) and [Mistral Common’s MP3 round-trip assertion](https://hydra.nixos.org/build/347794610/step/1/log/raw). #568430 already addresses the XGrammar warning.
- **Music Assistant on ARM:** [NumKong/USearch compilation fails](https://hydra.nixos.org/build/347794277) because SME code invokes SVE intrinsics without the required target settings.
- **Daft on Darwin:** [Delta Lake fails to link Python symbols](https://hydra.nixos.org/build/347203648/step/2/log/raw). Its `-undefined dynamic_lookup` flags live in a nested Cargo config that the root-directory build does not discover.

Torchcodec itself passed for Python 3.13 and 3.14 on all three platforms. The other failure groups already appeared in [#568426](https://github.com/NixOS/nixpkgs/pull/568426#issuecomment-5907252999).

These are baseline Hydra logs; the [PR-specific rerun](https://github.com/caniko/nixpkgs-review-gha/actions/runs/36753938212) is still pending.
