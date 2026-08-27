From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] huggingface: update
Date: Thu, 27 Aug 2026 08:40:39 +0000
Message-ID: <548960.c5436554501@nixpkgs.nixlore.dev>
In-Reply-To: <548960@nixpkgs.nixlore.dev>
References: <548960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548960#issuecomment-5436554501
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are locking up trying to call some HTTP thing:

```
Thread 926 (active)
    _http_backoff_base (huggingface_hub/utils/_http.py:528)
    http_backoff (huggingface_hub/utils/_http.py:600)
    _httpx_follow_relative_redirects_with_backoff (huggingface_hub/utils/_http.py:722)
    get_hf_file_metadata (huggingface_hub/file_download.py:1621)
    _inner_fn (huggingface_hub/utils/_validators.py:88)
    _get_metadata_or_catch_error (huggingface_hub/file_download.py:1714)
    _hf_hub_download_to_cache_dir (huggingface_hub/file_download.py:1148)
    hf_hub_download (huggingface_hub/file_download.py:1019)
    _inner_fn (huggingface_hub/utils/_validators.py:88)
    cached_files (transformers/utils/hub.py:438)
    cached_file (transformers/utils/hub.py:294)
    find_adapter_config_file (transformers/utils/peft_utils.py:84)
    _load_config (sentence_transformers/base/modules/transformer.py:2242)
    __init__ (sentence_transformers/base/modules/transformer.py:832)
    wrapper (sentence_transformers/util/decorators.py:92)
    test_query_expansion_unknown_key_raises (tests/multi_vector_encoder/test_model.py:132)
```
