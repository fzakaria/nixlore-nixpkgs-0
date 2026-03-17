From: "sebastianpetrovski" <sebastianpetrovski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] litellm: 1.80.0 -> 1.81.14
Date: Tue, 17 Mar 2026 12:35:56 +0000
Message-ID: <497015.c4074642788@nixpkgs.nixlore.dev>
In-Reply-To: <497015@nixpkgs.nixlore.dev>
References: <497015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497015#issuecomment-4074642788
X-GitHub-Login: sebastianpetrovski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reports and reruns.

I pushed a follow-up fix to make `nixosTests.litellm` independent of outbound tokenizer downloads at startup:

- seed `cl100k_base` into the tiktoken cache during `ExecStartPre` using a fixed-output fetch
- set `CUSTOM_TIKTOKEN_CACHE_DIR` (the variable LiteLLM maps to `TIKTOKEN_CACHE_DIR` internally)

I re-ran locally on this branch:

```console
nix build --no-link '.#nixosTests.litellm'
```

Result: ✅ pass, with LiteLLM reaching `Uvicorn running on http://127.0.0.1:8080`.

Also confirmed from test logs that the previous startup failure path (`openaipublic.blob.core.windows.net/.../cl100k_base.tiktoken`) is no longer hit.

I intentionally seeded only `cl100k_base` for now, since that is the encoding required in this startup path; we can extend if future test coverage shows additional required encodings.
