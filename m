From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.vllm: 0.9.1 -> 0.10.1.1
Date: Thu, 31 Jul 2025 11:58:49 +0000
Message-ID: <429117.c3139677971@nixpkgs.nixlore.dev>
In-Reply-To: <429117@nixpkgs.nixlore.dev>
References: <429117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429117#issuecomment-3139677971
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Got some error testing `./result/bin/vllm serve Qwen/Qwen2.5-1.5B-Instruct`:
> > ```
> >   File "/nix/store/w6y1y8b1l31gjkncdbl5g9d5pzbjkc57-python3.12-vllm-0.10.0/lib/python3.12/site-packages/vllm/v1/attention/backends/cpu_attn.py", line 587, in forward
> >     import intel_extension_for_pytorch.llm.modules as ipex_modules
> > ModuleNotFoundError: No module named 'intel_extension_for_pytorch'
> > INFO:     127.0.0.1:51088 - "POST /v1/completions HTTP/1.1" 500 Internal Server Error
> > ```
> 
> On which platform?

@NickCao I was able to serve this very model on a Ryzen CPU. Are you on Intel?
```
INFO 07-31 13:56:08 [serving_completion.py:77] Using default completion sampling params from model: {'repetition_penalty': 1.1, 'temperature': 0.7, 'top_k': 20, 'top_p': 0.8}
INFO 07-31 13:56:08 [api_server.py:1818] Starting vLLM API server 0 on http://0.0.0.0:8000
INFO 07-31 13:56:08 [launcher.py:29] Available routes are:
INFO 07-31 13:56:08 [launcher.py:37] Route: /openapi.json, Methods: GET, HEAD
INFO 07-31 13:56:08 [launcher.py:37] Route: /docs, Methods: GET, HEAD
INFO 07-31 13:56:08 [launcher.py:37] Route: /docs/oauth2-redirect, Methods: GET, HEAD
INFO 07-31 13:56:08 [launcher.py:37] Route: /redoc, Methods: GET, HEAD
INFO 07-31 13:56:08 [launcher.py:37] Route: /health, Methods: GET
INFO 07-31 13:56:08 [launcher.py:37] Route: /load, Methods: GET
INFO 07-31 13:56:08 [launcher.py:37] Route: /ping, Methods: POST
INFO 07-31 13:56:08 [launcher.py:37] Route: /ping, Methods: GET
INFO 07-31 13:56:08 [launcher.py:37] Route: /tokenize, Methods: POST
INFO 07-31 13:56:08 [launcher.py:37] Route: /detokenize, Methods: POST
INFO 07-31 13:56:08 [launcher.py:37] Route: /v1/models, Methods: GET
INFO 07-31 13:56:08 [launcher.py:37] Route: /version, Methods: GET
INFO 07-31 13:56:08 [launcher.py:37] Route: /v1/responses, Methods: POST
INFO 07-31 13:56:08 [launcher.py:37] Route: /v1/responses/{response_id}, Methods: GET
INFO 07-31 13:56:08 [launcher.py:37] Route: /v1/responses/{response_id}/cancel, Methods: POST
INFO 07-31 13:56:08 [launcher.py:37] Route: /v1/chat/completions, Methods: POST
INFO 07-31 13:56:08 [launcher.py:37] Route: /v1/completions, Methods: POST
INFO 07-31 13:56:08 [launcher.py:37] Route: /v1/embeddings, Methods: POST
INFO 07-31 13:56:08 [launcher.py:37] Route: /pooling, Methods: POST
INFO 07-31 13:56:08 [launcher.py:37] Route: /classify, Methods: POST
INFO 07-31 13:56:08 [launcher.py:37] Route: /score, Methods: POST
INFO 07-31 13:56:08 [launcher.py:37] Route: /v1/score, Methods: POST
INFO 07-31 13:56:08 [launcher.py:37] Route: /v1/audio/transcriptions, Methods: POST
INFO 07-31 13:56:08 [launcher.py:37] Route: /v1/audio/translations, Methods: POST
INFO 07-31 13:56:08 [launcher.py:37] Route: /rerank, Methods: POST
INFO 07-31 13:56:08 [launcher.py:37] Route: /v1/rerank, Methods: POST
INFO 07-31 13:56:08 [launcher.py:37] Route: /v2/rerank, Methods: POST
INFO 07-31 13:56:08 [launcher.py:37] Route: /scale_elastic_ep, Methods: POST
INFO 07-31 13:56:08 [launcher.py:37] Route: /is_scaling_elastic_ep, Methods: POST
INFO 07-31 13:56:08 [launcher.py:37] Route: /invocations, Methods: POST
INFO 07-31 13:56:08 [launcher.py:37] Route: /metrics, Methods: GET
INFO:     Started server process [748884]
INFO:     Waiting for application startup.
INFO:     Application startup complete.
```
