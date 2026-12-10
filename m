From: "herruzo99" <herruzo99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.litellm: 1.108.0 -> 1.113.0
Date: Thu, 10 Dec 2026 19:30:57 +0000
Message-ID: <600360.c7597915839@nixpkgs.nixlore.dev>
In-Reply-To: <600360@nixpkgs.nixlore.dev>
References: <600360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600360#issuecomment-7597915839
X-GitHub-Login: herruzo99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600360 --package crewai --package python313Packages.openai-agents --package python314Packages.crewai --package python313Packages.llama-cloud --package python313Packages.crewai`
Commit: `cc1bb1d8466b051ea1ad2bb505ecc87ad974324b`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- python313Packages.llama-cloud

  ✅ 4 packages built:

- crewai
- python313Packages.crewai
- python314Packages.crewai
- python313Packages.openai-agents

---

python313Packages.llama-cloud
<pre>           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/parxnfxfkkm8i0nc2zz13m49k2wnmyh8-python3.13-pydantic-2.13.4/lib/python3.13/site-packages/pydantic/type_adapter.py:441: in validate_python
    return self.validator.validate_python(
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   pydantic.errors.PydanticUserError: `TypeAdapter[typing.List[ForwardRef(&#x27;PipelineListItem&#x27;)]]` is not fully defined; you should define `typing.List[ForwardRef(&#x27;PipelineListItem&#x27;)]` and all referenced types, then call `.rebuild()` on the instance.
E
E   For further information visit https://errors.pydantic.dev/2.13/u/class-not-fully-defined
------------------------------ Captured log call -------------------------------
DEBUG    llama_cloud._base_client:_base_client.py:484 Request options: {&#x27;method&#x27;: &#x27;get&#x27;, &#x27;url&#x27;: &#x27;/api/v1/projects/proj-1&#x27;, &#x27;params&#x27;: {}}
DEBUG    llama_cloud._base_client:_base_client.py:1003 Sending HTTP Request: GET http://127.0.0.1:4010/api/v1/projects/proj-1
DEBUG    llama_cloud._base_client:_base_client.py:1041 HTTP Response: GET http://127.0.0.1:4010/api/v1/projects/proj-1 &quot;200 OK&quot; Headers({&#x27;content-length&#x27;: &#x27;55&#x27;, &#x27;content-type&#x27;: &#x27;application/json&#x27;})
DEBUG    llama_cloud._base_client:_base_client.py:484 Request options: {&#x27;method&#x27;: &#x27;get&#x27;, &#x27;url&#x27;: &#x27;/api/v1/pipelines&#x27;, &#x27;params&#x27;: {&#x27;organization_id&#x27;: None, &#x27;pipeline_name&#x27;: &#x27;docs&#x27;, &#x27;project_id&#x27;: &#x27;proj-1&#x27;}}
DEBUG    llama_cloud._base_client:_base_client.py:1003 Sending HTTP Request: GET http://127.0.0.1:4010/api/v1/pipelines?pipeline_name=docs&amp;project_id=proj-1
DEBUG    llama_cloud._base_client:_base_client.py:1041 HTTP Response: GET http://127.0.0.1:4010/api/v1/pipelines?pipeline_name=docs&amp;project_id=proj-1 &quot;200 OK&quot; Headers({&#x27;content-length&#x27;: &#x27;140&#x27;, &#x27;content-type&#x27;: &#x27;application/json&#x27;})
=========================== short test summary info ============================
FAILED tests/test_index_api_utils.py::test_name_lookup_reads_the_live_pipeline_by_id - pydantic.errors.PydanticUserError: `TypeAdapter[typing.List[ForwardRef(&#x27;Pip...
FAILED tests/test_index_api_utils.py::test_name_lookup_reports_a_pipeline_deleted_after_listing_as_not_found - pydantic.errors.PydanticUserError: `TypeAdapter[typing.List[ForwardRef(&#x27;Pip...
ERROR tests/test_index_api_utils.py::test_name_lookup_reads_the_live_pipeline_by_id - AssertionError: RESPX: some routes were not called!
ERROR tests/test_index_api_utils.py::test_name_lookup_reports_a_pipeline_deleted_after_listing_as_not_found - AssertionError: RESPX: some routes were not called!
============ 2 failed, 494 passed, 3983 skipped, 2 errors in 12.23s ============</pre>
