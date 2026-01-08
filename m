From: "enrico-benini" <enrico-benini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mycli: failing to build on mac
Date: Thu, 08 Jan 2026 15:34:50 +0000
Message-ID: <478104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478104
X-GitHub-Login: enrico-benini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When doing the `darwin-rebuild switch`, the command fails on `mycli` in particular on one of it's dependecies. I attach the log of the issue

### Steps to reproduce

run `darwin-rebuild switch`

### Expected behaviour

The package should be successfully installed

### Screenshots

_No response_

### Relevant log output
```console
nix log /nix/store/qs5j0rnmsy6i19nx3vgqfdhnmzg5sy9b-python3.13-llm-0.28.drv
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/pnj6202a4fhh6g6417pvl7ssw3r946nh-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/test_utils.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/rbrqdn6hpnb88pfyxj03a2dyh1gypdjj-001-disable-install-uninstall-commands.patch
patching file llm/cli.py
Hunk #1 succeeded at 3000 (offset 105 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
running egg_info
creating llm.egg-info
writing llm.egg-info/PKG-INFO
writing dependency_links to llm.egg-info/dependency_links.txt
writing entry points to llm.egg-info/entry_points.txt
writing requirements to llm.egg-info/requires.txt
writing top-level names to llm.egg-info/top_level.txt
...skipping...
adding 'llm/default_plugins/__init__.py'
adding 'llm/default_plugins/default_tools.py'
adding 'llm/default_plugins/openai_models.py'
adding 'llm-0.28.dist-info/licenses/LICENSE'
adding 'llm-0.28.dist-info/METADATA'
adding 'llm-0.28.dist-info/WHEEL'
adding 'llm-0.28.dist-info/entry_points.txt'
adding 'llm-0.28.dist-info/top_level.txt'
adding 'llm-0.28.dist-info/RECORD'
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built llm-0.28-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for llm-0.28-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed llm-0.28-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /nix/var/nix/builds/nix-99376-6912212/ in /nix/store/408sijz9rl8laf7n6h0j9dwrs4qas1y9-python3.13-llm-0.28...
patching script interpreter paths in /nix/store/408sijz9rl8laf7n6h0j9dwrs4qas1y9-python3.13-llm-0.28
stripping (with command strip and flags -S) in  /nix/store/408sijz9rl8laf7n6h0j9dwrs4qas1y9-python3.13-llm-0.28/lib /nix/store/408sijz9rl8la>
checking for references to /nix/var/nix/builds/nix-99376-6912212/ in /nix/store/rghhx5p5li3r3w39y3j0wi1n3yyfh8qm-python3.13-llm-0.28-dist...
patching script interpreter paths in /nix/store/rghhx5p5li3r3w39y3j0wi1n3yyfh8qm-python3.13-llm-0.28-dist
Rewriting #!/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/bin/python3.13 to #!/nix/store/48ak878425b9wyrkwd826d2043m3ii36-pyth>
wrapping `/nix/store/408sijz9rl8laf7n6h0j9dwrs4qas1y9-python3.13-llm-0.28/bin/llm'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: llm
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest tests/ -k not\ \(test_gpt4o_mini_sync_and_async\)\ and\ not\ \(test_embed_multi_files_encoding\) -svv
============================= test session starts ==============================
platform darwin -- Python 3.13.11, pytest-8.4.2, pluggy-1.6.0 -- /nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/bin/python3.13
cachedir: .pytest_cache
rootdir: /nix/var/nix/builds/nix-99376-6912212/source
configfile: pytest.ini
plugins: asyncio-1.3.0, httpx-0.35.0, anyio-4.12.0, recording-0.13.4, syrupy-5.0.0
asyncio: mode=Mode.STRICT, debug=False, asyncio_default_fixture_loop_scope=function, asyncio_default_test_loop_scope=function
collecting ... ^Mcollecting 15 items                                                            ^Mcollected 469 items / 11 deselected / 458 >

tests/test_aliases.py::test_set_alias[gpt-3.5-turbo] PASSED
tests/test_aliases.py::test_set_alias[chatgpt] PASSED
tests/test_aliases.py::test_remove_alias PASSED
tests/test_aliases.py::test_cli_aliases_list[args0] PASSED
tests/test_aliases.py::test_cli_aliases_list[args1] PASSED
tests/test_aliases.py::test_cli_aliases_list_json[args0] PASSED
tests/test_aliases.py::test_cli_aliases_list_json[args1] PASSED
tests/test_aliases.py::test_cli_aliases_set[args0-expected0-None] PASSED
tests/test_aliases.py::test_cli_aliases_set[args1-expected1-None] PASSED
tests/test_aliases.py::test_cli_aliases_set[args2-None-No model found matching query: mog] PASSED
tests/test_aliases.py::test_cli_aliases_path PASSED
tests/test_aliases.py::test_cli_aliases_remove PASSED
tests/test_aliases.py::test_cli_aliases_remove_invalid PASSED
tests/test_aliases.py::test_cli_aliases_are_registered[args0] PASSED
tests/test_aliases.py::test_cli_aliases_are_registered[args1] PASSED
tests/test_async.py::test_async_model PASSED
tests/test_async.py::test_async_model_conversation PASSED
tests/test_async.py::test_async_on_done PASSED
tests/test_async.py::test_async_conversation PASSED
tests/test_attachments.py::test_prompt_attachment[image/png-\x89PNG\r\n\x1a\n\x00\x00\x00\rIHDR\x00\x00\x00\xa6\x00\x00\x01\x1a\x02\x03\x00\>
tests/test_attachments.py::test_prompt_attachment[audio/wav-RIFF$\x00\x00\x00WAVEfmt \x10\x00\x00\x00\x01\x00\x01\x00D\xac\x00\x00] PASSED
tests/test_attachments.py::test_attachment_no_file_descriptor_leak PASSED
tests/test_chat.py::test_chat_basic PASSED
tests/test_chat.py::test_chat_system PASSED
tests/test_chat.py::test_chat_options PASSED
tests/test_chat.py::test_chat_multi[Hi\n!multi\nthis is multiple lines\nuntil the !end\n!end\nquit\n-expected0] PASSED
tests/test_chat.py::test_chat_multi[!multi\nthis is multiple lines\nquit\nuntil the !end\n!end\nquit\n-expected1] PASSED
tests/test_chat.py::test_chat_multi[!multi abc\nCustom delimiter\n!end\n!end 123\n!end abc\nquit\n-expected2] PASSED
tests/test_chat.py::test_llm_chat_creates_log_database[False] PASSED
tests/test_chat.py::test_llm_chat_creates_log_database[True] PASSED
tests/test_chat.py::test_chat_tools PASSED
tests/test_chat.py::test_chat_fragments PASSED
tests/test_chat_templates.py::test_chat_template_system_only_no_duplicate_prompt PASSED
tests/test_chat_templates.py::test_chat_system_fragments_only_first_turn PASSED
tests/test_chat_templates.py::test_chat_template_loads_tools_into_logs PASSED
tests/test_cli_openai_models.py::test_openai_models PASSED
tests/test_cli_openai_models.py::test_openai_options_min_max PASSED
tests/test_cli_openai_models.py::test_only_gpt4_audio_preview_allows_mp3_or_wav[mp3-gpt-4o-mini] PASSED
tests/test_cli_openai_models.py::test_only_gpt4_audio_preview_allows_mp3_or_wav[mp3-gpt-4o-audio-preview] PASSED
tests/test_cli_openai_models.py::test_only_gpt4_audio_preview_allows_mp3_or_wav[wav-gpt-4o-mini] PASSED
tests/test_cli_openai_models.py::test_only_gpt4_audio_preview_allows_mp3_or_wav[wav-gpt-4o-audio-preview] PASSED
tests/test_cli_options.py::test_set_model_default_options[args0-expected_options0-None] PASSED
tests/test_cli_options.py::test_set_model_default_options[args1-expected_options1-Error: temperature\n  Input should be a valid number] PASS>
tests/test_cli_options.py::test_set_model_default_options[args2-expected_options2-Extra inputs are not permitted] PASSED
tests/test_cli_options.py::test_model_options_list_and_show PASSED
tests/test_cli_options.py::test_model_options_clear PASSED
tests/test_cli_options.py::test_prompt_uses_model_options PASSED
tests/test_embed.py::test_demo_plugin PASSED
tests/test_embed.py::test_embed_huge_list[None-100] PASSED
tests/test_embed.py::test_embed_huge_list[10-100] PASSED
tests/test_embed.py::test_embed_store PASSED
tests/test_embed.py::test_embed_metadata PASSED
tests/test_embed.py::test_collection PASSED
tests/test_embed.py::test_similar PASSED
tests/test_embed.py::test_similar_prefixed PASSED
tests/test_embed.py::test_similar_by_id PASSED
tests/test_embed.py::test_embed_multi[False-None-100] PASSED
tests/test_embed.py::test_embed_multi[False-5-200] PASSED
tests/test_embed.py::test_embed_multi[True-None-100] PASSED
tests/test_embed.py::test_embed_multi[True-5-200] PASSED
tests/test_embed.py::test_collection_delete PASSED
tests/test_embed.py::test_binary_only_and_text_only_embedding_models PASSED
tests/test_embed_cli.py::test_embed_output_format[argument-json-[5, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]\n] PASSED
tests/test_embed_cli.py::test_embed_output_format[argument-base64-AACgQAAAoEAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA>
tests/test_embed_cli.py::test_embed_output_format[argument-hex-0000a0400000a0400000000000000000000000000000000000000000000000000000000000000>
tests/test_embed_cli.py::test_embed_output_format[argument-blob-\x00\x00\ufffd@\x00\x00\ufffd@\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x>
tests/test_embed_cli.py::test_embed_output_format[file-json-[5, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]\n] PASSED
tests/test_embed_cli.py::test_embed_output_format[file-base64-AACgQAAAoEAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA>
tests/test_embed_cli.py::test_embed_output_format[file-hex-0000a0400000a04000000000000000000000000000000000000000000000000000000000000000000>
tests/test_embed_cli.py::test_embed_output_format[file-blob-\x00\x00\ufffd@\x00\x00\ufffd@\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x>
tests/test_embed_cli.py::test_embed_output_format[stdin-json-[5, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]\n] PASSED
tests/test_embed_cli.py::test_embed_output_format[stdin-base64-AACgQAAAoEAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA>
tests/test_embed_cli.py::test_embed_output_format[stdin-hex-0000a0400000a0400000000000000000000000000000000000000000000000000000000000000000>
tests/test_embed_cli.py::test_embed_output_format[stdin-blob-\x00\x00\ufffd@\x00\x00\ufffd@\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\>
tests/test_embed_cli.py::test_embed_errors[args0-Must provide both collection and id] PASSED
tests/test_embed_cli.py::test_embed_store[None-None] PASSED
tests/test_embed_cli.py::test_embed_store[{"foo": "bar"}-None] PASSED
tests/test_embed_cli.py::test_embed_store[{"foo": [1, 2, 3]}-None] PASSED
tests/test_embed_cli.py::test_embed_store[[1, 2, 3]-metadata must be a JSON object] PASSED
tests/test_embed_cli.py::test_embed_store[{"foo": "incomplete}-metadata must be valid JSON] PASSED
tests/test_embed_cli.py::test_embed_store_binary PASSED
tests/test_embed_cli.py::test_collection_delete_errors PASSED
tests/test_embed_cli.py::test_similar_errors[args0-Missing argument 'COLLECTION'] PASSED
tests/test_embed_cli.py::test_similar_errors[args1-Collection does not exist] PASSED
tests/test_embed_cli.py::test_similar_errors[args2-ID not found in collection] PASSED
tests/test_embed_cli.py::test_similar_by_id_cli PASSED
tests/test_embed_cli.py::test_similar_by_id_cli_output_plain[-p] PASSED
tests/test_embed_cli.py::test_similar_by_id_cli_output_plain[--plain] PASSED
tests/test_embed_cli.py::test_similar_by_content_cli[argument] PASSED
tests/test_embed_cli.py::test_similar_by_content_cli[file] PASSED
tests/test_embed_cli.py::test_similar_by_content_cli[stdin] PASSED
tests/test_embed_cli.py::test_similar_by_content_prefixed[1-expected_result0] PASSED
tests/test_embed_cli.py::test_similar_by_content_prefixed[2-expected_result1] PASSED
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.csv-id,phrase\n1,hello world\n2,goodbye world-None-None-False] PASSED
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.csv-id,phrase\n1,hello world\n2,goodbye world-None-None-True] PASSED
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.csv-id,phrase\n1,hello world\n2,goodbye world-None-prefix-False] PASSED
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.csv-id,phrase\n1,hello world\n2,goodbye world-None-prefix-True] PASSED
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.csv-id,phrase\n1,hello world\n2,goodbye world-search_document: -None-False] PAS>
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.csv-id,phrase\n1,hello world\n2,goodbye world-search_document: -None-True] PASS>
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.csv-id,phrase\n1,hello world\n2,goodbye world-search_document: -prefix-False] P>
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.csv-id,phrase\n1,hello world\n2,goodbye world-search_document: -prefix-True] PA>
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.tsv-id\tphrase\n1\thello world\n2\tgoodbye world-None-None-False] PASSED
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.tsv-id\tphrase\n1\thello world\n2\tgoodbye world-None-None-True] PASSED
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.tsv-id\tphrase\n1\thello world\n2\tgoodbye world-None-prefix-False] PASSED
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.tsv-id\tphrase\n1\thello world\n2\tgoodbye world-None-prefix-True] PASSED
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.tsv-id\tphrase\n1\thello world\n2\tgoodbye world-search_document: -None-False] >
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.tsv-id\tphrase\n1\thello world\n2\tgoodbye world-search_document: -None-True] P>
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.tsv-id\tphrase\n1\thello world\n2\tgoodbye world-search_document: -prefix-False>
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.tsv-id\tphrase\n1\thello world\n2\tgoodbye world-search_document: -prefix-True]>
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.jsonl-{"id": 1, "phrase": "hello world"}\n{"id": 2, "phrase": "goodbye world"}->
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.jsonl-{"id": 1, "phrase": "hello world"}\n{"id": 2, "phrase": "goodbye world"}->
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.jsonl-{"id": 1, "phrase": "hello world"}\n{"id": 2, "phrase": "goodbye world"}->
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.jsonl-{"id": 1, "phrase": "hello world"}\n{"id": 2, "phrase": "goodbye world"}->
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.jsonl-{"id": 1, "phrase": "hello world"}\n{"id": 2, "phrase": "goodbye world"}->
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.jsonl-{"id": 1, "phrase": "hello world"}\n{"id": 2, "phrase": "goodbye world"}->
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.jsonl-{"id": 1, "phrase": "hello world"}\n{"id": 2, "phrase": "goodbye world"}->
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.jsonl-{"id": 1, "phrase": "hello world"}\n{"id": 2, "phrase": "goodbye world"}->
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.json-[{"id": 1, "phrase": "hello world"}, {"id": 2, "phrase": "goodbye world"}]>
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.json-[{"id": 1, "phrase": "hello world"}, {"id": 2, "phrase": "goodbye world"}]>
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.json-[{"id": 1, "phrase": "hello world"}, {"id": 2, "phrase": "goodbye world"}]>
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.json-[{"id": 1, "phrase": "hello world"}, {"id": 2, "phrase": "goodbye world"}]>
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.json-[{"id": 1, "phrase": "hello world"}, {"id": 2, "phrase": "goodbye world"}]>
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.json-[{"id": 1, "phrase": "hello world"}, {"id": 2, "phrase": "goodbye world"}]>
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.json-[{"id": 1, "phrase": "hello world"}, {"id": 2, "phrase": "goodbye world"}]>
tests/test_embed_cli.py::test_embed_multi_file_input[phrases.json-[{"id": 1, "phrase": "hello world"}, {"id": 2, "phrase": "goodbye world"}]>
tests/test_embed_cli.py::test_embed_multi_files_binary_store PASSED
tests/test_embed_cli.py::test_embed_multi_sql[None-None-True] PASSED
tests/test_embed_cli.py::test_embed_multi_sql[None-None-False] PASSED
tests/test_embed_cli.py::test_embed_multi_sql[None-prefix-True] PASSED
tests/test_embed_cli.py::test_embed_multi_sql[None-prefix-False] PASSED
tests/test_embed_cli.py::test_embed_multi_sql[search_document: -None-True] PASSED
tests/test_embed_cli.py::test_embed_multi_sql[search_document: -None-False] PASSED
tests/test_embed_cli.py::test_embed_multi_sql[search_document: -prefix-True] PASSED
tests/test_embed_cli.py::test_embed_multi_sql[search_document: -prefix-False] PASSED
tests/test_embed_cli.py::test_embed_multi_batch_size PASSED
tests/test_embed_cli.py::test_embed_multi_files[None-single] PASSED
tests/test_embed_cli.py::test_embed_multi_files[None-multi] PASSED
tests/test_embed_cli.py::test_embed_multi_files[search_document: -single] PASSED
tests/test_embed_cli.py::test_embed_multi_files[search_document: -multi] PASSED
tests/test_embed_cli.py::test_embed_multi_files_errors[args0-Invalid directory: not-a-dir] PASSED
tests/test_embed_cli.py::test_default_embedding_model PASSED
tests/test_embed_cli.py::test_llm_embed_models_query[args0-text-embedding-3-large] PASSED
tests/test_embed_cli.py::test_llm_embed_models_query[args1-text-embedding-3-large] PASSED
tests/test_embed_cli.py::test_default_embed_model_errors[embed-False] PASSED
tests/test_embed_cli.py::test_default_embed_model_errors[embed-True] PASSED
tests/test_embed_cli.py::test_default_embed_model_errors[embed-multi-False] PASSED
tests/test_embed_cli.py::test_default_embed_model_errors[embed-multi-True] PASSED
tests/test_embed_cli.py::test_duplicate_content_embedded_only_once PASSED
tests/test_encode_decode.py::test_roundtrip[array0] PASSED
tests/test_encode_decode.py::test_roundtrip[array1] PASSED
tests/test_fragments_cli.py::test_fragments_set_show_remove PASSED
tests/test_fragments_cli.py::test_fragments_list PASSED
tests/test_fragments_cli.py::test_fragment_url_user_agent PASSED
tests/test_keys.py::test_keys_in_user_path[env0] PASSED
tests/test_keys.py::test_keys_in_user_path[env1] PASSED
tests/test_keys.py::test_keys_set PASSED
tests/test_keys.py::test_keys_get PASSED
tests/test_keys.py::test_keys_list[args0] PASSED
tests/test_keys.py::test_keys_list[args1] PASSED
tests/test_keys.py::test_uses_correct_key PASSED
tests/test_llm.py::test_version PASSED
tests/test_llm.py::test_llm_prompt_creates_log_database[False] PASSED
tests/test_llm.py::test_llm_prompt_creates_log_database[True] PASSED
tests/test_llm.py::test_llm_default_prompt[True-logs_args0-False-True] PASSED
tests/test_llm.py::test_llm_default_prompt[True-logs_args0-False-False] PASSED
tests/test_llm.py::test_llm_default_prompt[True-logs_args0-False-split] PASSED
tests/test_llm.py::test_llm_default_prompt[False-logs_args1-True-True] PASSED
tests/test_llm.py::test_llm_default_prompt[False-logs_args1-True-False] PASSED
tests/test_llm.py::test_llm_default_prompt[False-logs_args1-True-split] PASSED
tests/test_llm.py::test_llm_default_prompt[False-logs_args2-False-True] PASSED
tests/test_llm.py::test_llm_default_prompt[False-logs_args2-False-False] PASSED
tests/test_llm.py::test_llm_default_prompt[False-logs_args2-False-split] PASSED
tests/test_llm.py::test_llm_default_prompt[False-logs_args3-True-True] PASSED
tests/test_llm.py::test_llm_default_prompt[False-logs_args3-True-False] PASSED
tests/test_llm.py::test_llm_default_prompt[False-logs_args3-True-split] PASSED
tests/test_llm.py::test_llm_default_prompt[True-logs_args4-False-True] PASSED
tests/test_llm.py::test_llm_default_prompt[True-logs_args4-False-False] PASSED
tests/test_llm.py::test_llm_default_prompt[True-logs_args4-False-split] PASSED
tests/test_llm.py::test_llm_default_prompt[True-logs_args5-True-True] PASSED
tests/test_llm.py::test_llm_default_prompt[True-logs_args5-True-False] PASSED
tests/test_llm.py::test_llm_default_prompt[True-logs_args5-True-split] PASSED
tests/test_llm.py::test_llm_prompt_continue[False] PASSED
tests/test_llm.py::test_llm_prompt_continue[True] PASSED
tests/test_llm.py::test_extract_fenced_code[args0-True] PASSED
tests/test_llm.py::test_extract_fenced_code[args1-True] PASSED
tests/test_llm.py::test_extract_fenced_code[args2-True] PASSED
tests/test_llm.py::test_extract_fenced_code[args3-True] PASSED
tests/test_llm.py::test_extract_fenced_code[args4-False] PASSED
tests/test_llm.py::test_openai_chat_stream PASSED
tests/test_llm.py::test_openai_completion PASSED
tests/test_llm.py::test_openai_completion_system_prompt_error PASSED
tests/test_llm.py::test_openai_completion_logprobs_stream PASSED
tests/test_llm.py::test_openai_completion_logprobs_nostream PASSED
tests/test_llm.py::test_openai_localai_configuration PASSED
tests/test_llm.py::test_prompt_select_model_with_queries[args0-0] PASSED
tests/test_llm.py::test_prompt_select_model_with_queries[args1-0] PASSED
tests/test_llm.py::test_prompt_select_model_with_queries[args2-1] PASSED
tests/test_llm.py::test_prompt_select_model_with_queries[args3-1] PASSED
tests/test_llm.py::test_llm_models_options PASSED
tests/test_llm.py::test_llm_models_async PASSED
tests/test_llm.py::test_llm_models_filter[args0-expected_model_ids0-None] PASSED
tests/test_llm.py::test_llm_models_filter[args1-expected_model_ids1-None] PASSED
tests/test_llm.py::test_llm_models_filter[args2-expected_model_ids2-None] PASSED
tests/test_llm.py::test_llm_models_filter[args3-expected_model_ids3-unexpected_model_ids3] PASSED
tests/test_llm.py::test_llm_models_filter[args4-expected_model_ids4-unexpected_model_ids4] PASSED
tests/test_llm.py::test_llm_user_dir PASSED
tests/test_llm.py::test_model_defaults PASSED
tests/test_llm.py::test_get_models PASSED
tests/test_llm.py::test_get_async_models PASSED
tests/test_llm.py::test_mock_model PASSED
tests/test_llm.py::test_schema[False] PASSED
tests/test_llm.py::test_schema[True] PASSED
tests/test_llm.py::test_model_environment_variable PASSED
tests/test_llm.py::test_schema_via_cli[True] PASSED
tests/test_llm.py::test_schema_via_cli[False] PASSED
tests/test_llm.py::test_schema_using_dsl[args0-expected0] PASSED
tests/test_llm.py::test_schema_using_dsl[args1-expected1] PASSED
tests/test_llm.py::test_schema_async[False] PASSED
tests/test_llm.py::test_schema_async[True] PASSED
tests/test_llm.py::test_mock_key_model PASSED
tests/test_llm.py::test_mock_async_key_model PASSED
tests/test_llm.py::test_sync_on_done PASSED
tests/test_llm.py::test_schemas_dsl PASSED
tests/test_llm.py::test_llm_prompt_continue_with_database[False] PASSED
tests/test_llm.py::test_llm_prompt_continue_with_database[True] PASSED
tests/test_llm.py::test_default_exports PASSED
tests/test_llm_logs.py::test_logs_text[False] PASSED
tests/test_llm_logs.py::test_logs_text[True] PASSED
tests/test_llm_logs.py::test_logs_json[None] PASSED
tests/test_llm_logs.py::test_logs_json[0] PASSED
tests/test_llm_logs.py::test_logs_json[2] PASSED
tests/test_llm_logs.py::test_logs_response_only[args0] PASSED
tests/test_llm_logs.py::test_logs_response_only[args1] PASSED
tests/test_llm_logs.py::test_logs_response_only[args2] PASSED
tests/test_llm_logs.py::test_logs_response_only[args3] PASSED
tests/test_llm_logs.py::test_logs_extract_first_code[args0] PASSED
tests/test_llm_logs.py::test_logs_extract_first_code[args1] PASSED
tests/test_llm_logs.py::test_logs_extract_first_code[args2] PASSED
tests/test_llm_logs.py::test_logs_extract_first_code[args3] PASSED
tests/test_llm_logs.py::test_logs_extract_first_code[args4] PASSED
tests/test_llm_logs.py::test_logs_extract_first_code[args5] PASSED
tests/test_llm_logs.py::test_logs_extract_first_code[args6] PASSED
tests/test_llm_logs.py::test_logs_extract_last_code[args0] PASSED
tests/test_llm_logs.py::test_logs_extract_last_code[args1] PASSED
tests/test_llm_logs.py::test_logs_extract_last_code[args2] PASSED
tests/test_llm_logs.py::test_logs_extract_last_code[args3] PASSED
tests/test_llm_logs.py::test_logs_extract_last_code[args4] PASSED
tests/test_llm_logs.py::test_logs_extract_last_code[args5] PASSED
tests/test_llm_logs.py::test_logs_short[None--s] PASSED
tests/test_llm_logs.py::test_logs_short[None---short] PASSED
tests/test_llm_logs.py::test_logs_short[-u--s] PASSED
tests/test_llm_logs.py::test_logs_short[-u---short] PASSED
tests/test_llm_logs.py::test_logs_short[--usage--s] PASSED
tests/test_llm_logs.py::test_logs_short[--usage---short] PASSED
tests/test_llm_logs.py::test_logs_path[env0] PASSED
tests/test_llm_logs.py::test_logs_path[env1] PASSED
tests/test_llm_logs.py::test_logs_filtered[None-davinci] PASSED
tests/test_llm_logs.py::test_logs_filtered[None-curie] PASSED
tests/test_llm_logs.py::test_logs_filtered[-p-davinci] PASSED
tests/test_llm_logs.py::test_logs_filtered[-p-curie] PASSED
tests/test_llm_logs.py::test_logs_filtered[--path-davinci] PASSED
tests/test_llm_logs.py::test_logs_filtered[--path-curie] PASSED
tests/test_llm_logs.py::test_logs_filtered[-d-davinci] PASSED
tests/test_llm_logs.py::test_logs_filtered[-d-curie] PASSED
tests/test_llm_logs.py::test_logs_filtered[--database-davinci] PASSED
tests/test_llm_logs.py::test_logs_filtered[--database-curie] PASSED
tests/test_llm_logs.py::test_logs_search[-extra_args0-expected0] PASSED
tests/test_llm_logs.py::test_logs_search[llama-extra_args1-expected1] PASSED
tests/test_llm_logs.py::test_logs_search[alpaca-extra_args2-expected2] PASSED
tests/test_llm_logs.py::test_logs_search[llama-extra_args3-expected3] PASSED
tests/test_llm_logs.py::test_logs_search[llama-extra_args4-expected4] PASSED
tests/test_llm_logs.py::test_logs_search[llama-extra_args5-expected5] PASSED
tests/test_llm_logs.py::test_logs_search[llama-extra_args6-expected6] PASSED
tests/test_llm_logs.py::test_logs_search[llama-extra_args7-expected7] PASSED
tests/test_llm_logs.py::test_logs_schema[args0-{"name": "1"}\n{"name": "0"}\n] PASSED
tests/test_llm_logs.py::test_logs_schema[args1-{"items": [{"name": "one"}, {"name": "two"}]}\n{"items": [{"name": "one"}, {"name": "two"}]}\>
tests/test_llm_logs.py::test_logs_schema[args2-[{"items": [{"name": "one"}, {"name": "two"}]},\n {"items": [{"name": "one"}, {"name": "two"}>
tests/test_llm_logs.py::test_logs_schema[args3-{"name": "one"}\n{"name": "two"}\n{"name": "one"}\n{"name": "two"}\n{"name": "one"}\n{"name":>
tests/test_llm_logs.py::test_logs_schema_data_ids PASSED
tests/test_llm_logs.py::test_schemas_list_yaml[args0-- id: [a-f0-9]{32}\n  summary: \\|\n    \n  usage: \\|\n    4 times, most recently \\d{>
tests/test_llm_logs.py::test_schemas_list_yaml[args1-- id: [a-f0-9]{32}\n  summary: \\|\n    \n  usage: \\|\n    4 times, most recently \\d{>
tests/test_llm_logs.py::test_schemas_list_json[False] PASSED
tests/test_llm_logs.py::test_schemas_list_json[True] PASSED
tests/test_llm_logs.py::test_logs_fragments[fragment_refs0-expected0] FAILED
tests/test_llm_logs.py::test_logs_fragments[fragment_refs1-expected1] PASSED
tests/test_llm_logs.py::test_logs_fragments[fragment_refs2-expected2] FAILED
tests/test_llm_logs.py::test_logs_fragments_markdown PASSED
tests/test_llm_logs.py::test_expand_fragment_json[-e] FAILED
tests/test_llm_logs.py::test_expand_fragment_json[--expand] FAILED
tests/test_llm_logs.py::test_expand_fragment_markdown FAILED
tests/test_llm_logs.py::test_logs_tools PASSED
tests/test_llm_logs.py::test_logs_backup PASSED
tests/test_llm_logs.py::test_logs_resolved_model[False] PASSED
tests/test_llm_logs.py::test_logs_resolved_model[True] PASSED
tests/test_migrate.py::test_migrate_blank PASSED
tests/test_migrate.py::test_migrate_from_original_schema[True] PASSED
tests/test_migrate.py::test_migrate_from_original_schema[False] PASSED
tests/test_migrate.py::test_migrations_with_legacy_alter_table PASSED
tests/test_migrate.py::test_migrations_for_embeddings PASSED
tests/test_migrate.py::test_backfill_content_hash PASSED
tests/test_plugins.py::test_register_commands PASSED
tests/test_plugins.py::test_register_template_loaders PASSED
tests/test_plugins.py::test_register_fragment_loaders PASSED
tests/test_plugins.py::test_register_tools PASSED
tests/test_plugins.py::test_register_toolbox PASSED
tests/test_plugins.py::test_register_toolbox_fails_on_bad_class PASSED
tests/test_plugins.py::test_toolbox_logging_async PASSED
tests/test_plugins.py::test_plugins_command PASSED
tests/test_templates.py::test_template_evaluate[S: $input-None-None-params0-S: input-None-None] PASSED
tests/test_templates.py::test_template_evaluate[S: $input-system-None-params1-S: input-system-None] PASSED
tests/test_templates.py::test_template_evaluate[No vars-None-None-params2-No vars-None-None] PASSED
tests/test_templates.py::test_template_evaluate[$one and $two-None-None-params3-None-None-Missing variables: one, two] PASSED
tests/test_templates.py::test_template_evaluate[$one and $two-None-None-params4-1 and 2-None-None] PASSED
tests/test_templates.py::test_template_evaluate[$one and $two-None-defaults5-params5-1 and 2-None-None] PASSED
tests/test_templates.py::test_template_evaluate[$one and $$2-None-None-params6-1 and $2-None-None] PASSED
tests/test_templates.py::test_template_evaluate[$one and $two-None-defaults7-params7-1 and 2-None-None] PASSED
tests/test_templates.py::test_templates_list_no_templates_found PASSED
tests/test_templates.py::test_templates_list[args0] PASSED
tests/test_templates.py::test_templates_list[args1] PASSED
tests/test_templates.py::test_templates_prompt_save[args0-expected0-None] PASSED
tests/test_templates.py::test_templates_prompt_save[args1-expected1-None] PASSED
tests/test_templates.py::test_templates_prompt_save[args2-expected2-None] PASSED
tests/test_templates.py::test_templates_prompt_save[args3-None---save cannot be used with --template] PASSED
tests/test_templates.py::test_templates_prompt_save[args4-None---save cannot be used with --continue] PASSED
tests/test_templates.py::test_templates_prompt_save[args5-None---save cannot be used with --cid] PASSED
tests/test_templates.py::test_templates_prompt_save[args6-None---save cannot be used with --cid] PASSED
tests/test_templates.py::test_templates_prompt_save[args7-expected7-None] PASSED
tests/test_templates.py::test_templates_prompt_save[args8-expected8-None] PASSED
tests/test_templates.py::test_templates_prompt_save[args9-expected9-None] PASSED
tests/test_templates.py::test_templates_prompt_save[args10-expected10-None] PASSED
tests/test_templates.py::test_templates_prompt_save[args11-expected11-None] PASSED
tests/test_templates.py::test_templates_prompt_save[args12-expected12-None] PASSED
tests/test_templates.py::test_templates_prompt_save[args13-expected13-None] PASSED
tests/test_templates.py::test_templates_error_on_missing_schema PASSED
tests/test_templates.py::test_execute_prompt_with_a_template['Summarize this: $input'-Input text-extra_args0-gpt-4o-mini-Summarize this: Inp>
tests/test_templates.py::test_execute_prompt_with_a_template[prompt: 'Summarize this: $input'\nmodel: gpt-4-Input text-extra_args1-gpt-4-Sum>
tests/test_templates.py::test_execute_prompt_with_a_template[prompt: 'Summarize this: $input'-Input text-extra_args2-gpt-4-Summarize this: I>
tests/test_templates.py::test_execute_prompt_with_a_template[boo-Input text-extra_args3-gpt-4o-mini-expected_input3-None-None] PASSED
tests/test_templates.py::test_execute_prompt_with_a_template[prompt: 'Say $hello'-Input text-extra_args4-None-None-Error: Missing variables:>
tests/test_templates.py::test_execute_prompt_with_a_template[prompt: 'Say $hello'-Input text-extra_args5-gpt-4o-mini-Say Blah\nInput text-No>
tests/test_templates.py::test_execute_prompt_with_a_template[prompt: 'Say pelican'--extra_args6-gpt-4o-mini-Say pelican-None-None] PASSED
tests/test_templates.py::test_execute_prompt_with_a_template[system: 'Summarize this'-Input text-extra_args7-gpt-4o-mini-expected_input7-Non>
tests/test_templates.py::test_execute_prompt_with_a_template[prompt: 'Summarize this: $input'\noptions:\n  temperature: 0.5-Input text-extra>
tests/test_templates.py::test_execute_prompt_with_a_template[prompt: 'Summarize this: $input'\noptions:\n  temperature: 0.5-Input text-extra>
tests/test_templates.py::test_execute_prompt_from_template_url[system: system\nprompt: prompt-expected0] PASSED
tests/test_templates.py::test_execute_prompt_from_template_url[prompt: |\n  This is\n  \n  code to extract\n  -expected1] PASSED
tests/test_templates.py::test_execute_prompt_from_template_url[extract: true\nprompt: |\n  {"raw": "This is\\n\\ncode to extract\\n"}->
tests/test_templates.py::test_execute_prompt_from_template_path PASSED
tests/test_templates.py::test_tools_in_templates[alias-True-True] PASSED
tests/test_templates.py::test_tools_in_templates[file-True-True] PASSED
tests/test_templates.py::test_tools_in_templates[url-True-False] PASSED
tests/test_templates.py::test_tools_in_templates[plugin-True-False] PASSED
tests/test_tools.py::test_tool_use_basic PASSED
tests/test_tools.py::test_tool_use_chain_of_two_calls PASSED
tests/test_tools.py::test_tool_use_async_tool_function PASSED
tests/test_tools.py::test_async_tools_run_tools_in_parallel PASSED
tests/test_tools.py::test_async_toolbox PASSED
tests/test_tools.py::test_toolbox_add_tool PASSED
tests/test_tools.py::test_toolbox_add_tool_with_pass_self PASSED
tests/test_tools.py::test_conversation_with_tools PASSED
tests/test_tools.py::test_default_tool_llm_version PASSED
tests/test_tools.py::test_cli_tools_with_options PASSED
tests/test_tools.py::test_functions_tool_locals PASSED
tests/test_tools.py::test_default_tool_llm_time PASSED
tests/test_tools.py::test_incorrect_tool_usage PASSED
tests/test_tools.py::test_tool_returning_attachment PASSED
tests/test_tools.py::test_async_tool_returning_attachment PASSED
tests/test_tools.py::test_tool_conversation_settings PASSED
tests/test_tools.py::test_tool_conversation_settings_async PASSED
tests/test_tools.py::test_tool_errors[False] PASSED
tests/test_tools.py::test_tool_errors[True] PASSED
tests/test_tools.py::test_chain_sync_cancel_only_first_of_two PASSED
tests/test_tools.py::test_chain_async_cancel_only_first_of_two PASSED
tests/test_tools_streaming.py::test_tools_streaming_variant_a PASSED
tests/test_tools_streaming.py::test_tools_streaming_variant_b PASSED
tests/test_tools_streaming.py::test_tools_streaming_variant_c PASSED
tests/test_utils.py::test_simplify_usage_dict[input_data0-expected_output0] PASSED
tests/test_utils.py::test_simplify_usage_dict[input_data1-expected_output1] PASSED
tests/test_utils.py::test_simplify_usage_dict[input_data2-expected_output2] PASSED
tests/test_utils.py::test_simplify_usage_dict[input_data3-expected_output3] PASSED
tests/test_utils.py::test_simplify_usage_dict[input_data4-expected_output4] PASSED
tests/test_utils.py::test_extract_fenced_code_block[This is a sample text without any code blocks.-False-None] PASSED
tests/test_utils.py::test_extract_fenced_code_block[Here is some text.\n\n\ndef foo():\n    return 'bar'\n\n\nMore text.-False-def foo>
tests/test_utils.py::test_extract_fenced_code_block[Here is some text.\n\n\ndef foo():\n    return 'bar'\n\n\nMore text.-False-d>
tests/test_utils.py::test_extract_fenced_code_block[Here is some text.\n\n`\ndef foo():\n    return 'bar'\n`\n\nMore text.-False-def f>
tests/test_utils.py::test_extract_fenced_code_block[Here is some text.\n\n`\nfunction foo() {\n    return 'bar';\n}\n`\n\nMo>
tests/test_utils.py::test_extract_fenced_code_block[Here is some text.\n\n\ndef foo():\n    return 'bar'\n`\n\nMore text.-False->
tests/test_utils.py::test_extract_fenced_code_block[First code block:\n\n\ndef foo():\n    return 'bar'\n\n\nSecond code block:\>
tests/test_utils.py::test_extract_fenced_code_block[First code block:\n\n\ndef foo():\n    return 'bar'\n\n\nSecond code block:\>
tests/test_utils.py::test_extract_fenced_code_block[First code block:\n\n\ndef foo():\n    return 'bar'\n\n\nSecond code block:\>
tests/test_utils.py::test_extract_fenced_code_block[Here is some text.\n\n\ndef foo():\n    return `bar`\n\n\nMore text.-False-d>
tests/test_utils.py::test_schema_dsl[name, bio-expected0] PASSED
tests/test_utils.py::test_schema_dsl[name, age int, balance float, active bool-expected1] PASSED
tests/test_utils.py::test_schema_dsl[name: full name, age int: years old-expected2] PASSED
tests/test_utils.py::test_schema_dsl[\n        name\n        bio\n        age int\n        -expected3] PASSED
tests/test_utils.py::test_schema_dsl[\n        name: the person's name\n        age int: their age in years, must be positive\n        bio: >
tests/test_utils.py::test_schema_dsl[-expected5] PASSED
tests/test_utils.py::test_schema_dsl[name str, description str-expected6] PASSED
tests/test_utils.py::test_schema_dsl[  name  ,  age   int  :  person's age  -expected7] PASSED
tests/test_utils.py::test_schema_dsl_multi PASSED
tests/test_utils.py::test_truncate_string[Hello, world!-100-False-False-Hello, world!] PASSED
tests/test_utils.py::test_truncate_string[Hello, world!-5-False-False-He...] PASSED
tests/test_utils.py::test_truncate_string[-10-False-False-] PASSED
tests/test_utils.py::test_truncate_string[None-10-False-False-None] PASSED
tests/test_utils.py::test_truncate_string[Hello   world!-100-True-False-Hello world!] PASSED
tests/test_utils.py::test_truncate_string[Hello \n\t world!-100-True-False-Hello world!] PASSED
tests/test_utils.py::test_truncate_string[Hello   world!-5-True-False-He...] PASSED
tests/test_utils.py::test_truncate_string[Hello, world!-10-False-True-He... d!] PASSED
tests/test_utils.py::test_truncate_string[Hello, world!-7-False-False-Hell...] PASSED
tests/test_utils.py::test_truncate_string[1234567890-7-False-False-1234...] PASSED
tests/test_utils.py::test_truncate_string[Hello   world!-10-True-True-He... d!] PASSED
tests/test_utils.py::test_truncate_string[Hello \n\t world!-12-True-True-Hello world!] PASSED
tests/test_utils.py::test_truncate_string[12345-5-False-False-12345] PASSED
tests/test_utils.py::test_truncate_string[123456-5-False-False-12...0] PASSED
tests/test_utils.py::test_truncate_string[12345-5-False-True-12345] PASSED
tests/test_utils.py::test_truncate_string[123456-5-False-False-12...1] PASSED
tests/test_utils.py::test_truncate_string[AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA>
tests/test_utils.py::test_truncate_string[AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA>
tests/test_utils.py::test_truncate_string[123456789-9-False-False-123456789] PASSED
tests/test_utils.py::test_truncate_string[1234567890-9-False-False-123456...] PASSED
tests/test_utils.py::test_truncate_string[123456789-9-False-True-123456789] PASSED
tests/test_utils.py::test_truncate_string[1234567890-9-False-True-12... 90_0] PASSED
tests/test_utils.py::test_truncate_string[1234567890-8-False-True-12345...] PASSED
tests/test_utils.py::test_truncate_string[1234567890-9-False-True-12... 90_1] PASSED
tests/test_utils.py::test_test_truncate_string_keep_end[0123456789-10-True-None-0123456789] PASSED
tests/test_utils.py::test_test_truncate_string_keep_end[012345678901234-14-True-4-0123... 1234] PASSED
tests/test_utils.py::test_test_truncate_string_keep_end[abcdefghijklmnopqrstuvwxyz-10-True-2-ab... yz] PASSED
tests/test_utils.py::test_test_truncate_string_keep_end[abcdefghijklmnopqrstuvwxyz-12-True-3-abc... xyz] PASSED
tests/test_utils.py::test_test_truncate_string_keep_end[abcdefghijklmnopqrstuvwxyz-8-True-None-abcde...] PASSED
tests/test_utils.py::test_maybe_fenced_code[<div><p>Test</p><span>Test</span><a>Test</a><b>Test</b><i>Test</i><u>Test</u>-True] PASSED
tests/test_utils.py::test_maybe_fenced_code[<p>Just a paragraph</p>-False] PASSED
tests/test_utils.py::test_maybe_fenced_code[line1\nline2\nline3\nline4\nline5-True] PASSED
tests/test_utils.py::test_maybe_fenced_code[xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx>
tests/test_utils.py::test_maybe_fenced_code[<div>\n<p>Line 1</p>\n<p>Line 2</p>\n<p>Line 3</p>\n</div>-True] PASSED
tests/test_utils.py::test_maybe_fenced_code[<div><p>Only two</p></div>-False] PASSED
tests/test_utils.py::test_maybe_fenced_code[-False] PASSED
tests/test_utils.py::test_maybe_fenced_code[\ndef test():\n    pass\n-True] PASSED
tests/test_utils.py::test_backtick_count_adjustment[def test():\n    pass-3] PASSED
tests/test_utils.py::test_backtick_count_adjustment[\ndef test():\n    pass\n-4] PASSED
tests/test_utils.py::test_backtick_count_adjustment[`\ndef test():\n    pass\n`-5] PASSED
tests/test_utils.py::test_instantiate_valid[Files-Files-expected_attrs0] PASSED
tests/test_utils.py::test_instantiate_valid[Files()-Files-expected_attrs1] PASSED
tests/test_utils.py::test_instantiate_valid[Files("tmp")-Files-expected_attrs2] PASSED
tests/test_utils.py::test_instantiate_valid[Files({"dir": "/tmp"})-Files-expected_attrs3] PASSED
tests/test_utils.py::test_instantiate_valid[Files(dir="/data")-Files-expected_attrs4] PASSED
tests/test_utils.py::test_instantiate_valid[ValueFlag({"value": 123, "flag": true})-ValueFlag-expected_attrs5] PASSED
tests/test_utils.py::test_instantiate_valid[ValueFlag(flag=true)-ValueFlag-expected_attrs6] PASSED
tests/test_utils.py::test_instantiate_valid[ValueFlag(value=123, flag=false)-ValueFlag-expected_attrs7] PASSED
tests/test_utils.py::test_instantiate_invalid[Files({"dir":})] PASSED
tests/test_utils.py::test_instantiate_invalid[Files(] PASSED
tests/test_utils.py::test_instantiate_invalid[Files(dir=)] PASSED
tests/test_utils.py::test_instantiate_invalid[Files({"dir": [})] PASSED
tests/test_utils.py::test_instantiate_invalid[Files(.)] PASSED
tests/test_utils.py::test_instantiate_invalid[Files(this is invalid)] PASSED
tests/test_utils.py::test_instantiate_invalid[ValueFlag(value=123, flag=falseTypo)] PASSED
tests/test_utils.py::test_get_key PASSED
tests/test_utils.py::test_monotonic_ulids PASSED
tests/test_utils.py::test_toolbox_config_capture PASSED

=================================== FAILURES ===================================
________________ test_logs_fragments[fragment_refs0-expected0] _________________

fragments_fixture = {'collected': {'both_fragments_id': {'both_fragments': '01kef3fxhmst7k1ty13tt1bsza'}, 'multi_prompt_fragment_id': {'mu..>
fragment_refs = ['hash1']
expected = [{'name': 'single_prompt_fragment', 'prompt_fragments': ['b4887c00c11d318678012a003fc53203dae1f7a7337e58c982485dbe055d...60a19107>

    @pytest.mark.parametrize(
        "fragment_refs,expected",
        (
            (
                ["hash1"],
                [
                    {
                        "name": "single_prompt_fragment",
                        "prompt_fragments": ["hash1"],
                        "system_fragments": [],
                    },
                    {
                        "name": "multi_prompt_fragment",
                        "prompt_fragments": ["hash1", "hash2"],
                        "system_fragments": [],
                    },
                    {
                        "name": "multi_system_fragment",
                        "prompt_fragments": [],
                        "system_fragments": ["hash1", "hash2"],
                    },
                    {
                        "name": "both_fragments",
                        "prompt_fragments": ["hash1", "hash2"],
                        "system_fragments": ["hash3", "hash4"],
                    },
                ],
            ),
            (
                ["alias_3"],
                [
                    {
                        "name": "both_fragments",
                        "prompt_fragments": ["hash1", "hash2"],
                        "system_fragments": ["hash3", "hash4"],
                    },
                    {
                        "name": "single_system_fragment_with_alias",
                        "prompt_fragments": [],
                        "system_fragments": ["hash4"],
                    },
                ],
            ),
            # Testing for AND condition
            (
                ["hash1", "hash4"],
                [
                    {
                        "name": "both_fragments",
                        "prompt_fragments": ["hash1", "hash2"],
                        "system_fragments": ["hash3", "hash4"],
                    },
                ],
            ),
        ),
    )
    def test_logs_fragments(fragments_fixture, fragment_refs, expected):
        fragments_log_path = fragments_fixture["path"]
        fragment_hashes_by_slug = fragments_fixture["fragment_hashes_by_slug"]
        runner = CliRunner()
        args = ["logs", "-d", fragments_log_path, "-n", "0"]
        for ref in fragment_refs:
            args.extend(["-f", ref])
        result = runner.invoke(cli, args + ["--json"], catch_exceptions=False)
        assert result.exit_code == 0
        output = result.output
        responses = json.loads(output)
        # Re-shape that to same shape as expected
        reshaped = [
            {
                "name": response["prompt"].replace("prompt: ", ""),
                "prompt_fragments": [
                    fragment["hash"] for fragment in response["prompt_fragments"]
                ],
                "system_fragments": [
                    fragment["hash"] for fragment in response["system_fragments"]
                ],
            }
            for response in responses
        ]
        # Replace aliases with hash IDs in expected
        for item in expected:
            item["prompt_fragments"] = [
                fragment_hashes_by_slug.get(ref, ref) for ref in item["prompt_fragments"]
            ]
            item["system_fragments"] = [
                fragment_hashes_by_slug.get(ref, ref) for ref in item["system_fragments"]
            ]
>       assert reshaped == expected
E       AssertionError: assert [{'name': 'multi_system_fragment', 'prompt_fragments': [], 'system_fragments': ['b4887c00c11d318678012a003fc5>
E
E         At index 0 diff: {'name': 'multi_system_fragment', 'prompt_fragments': [], 'system_fragments': ['b4887c00c11d318678012a003fc53203d>
E         Right contains 3 more items, first extra item: {'name': 'multi_prompt_fragment', 'prompt_fragments': ['b4887c00c11d318678012a003fc>
E
E         Full diff:
E           [
E         -     {
E         -         'name': 'single_prompt_fragment',
E         -         'prompt_fragments': [
E         -             'b4887c00c11d318678012a003fc53203dae1f7a7337e58c982485dbe055d50fb',
E         -         ],
E         -         'system_fragments': [],
E         -     },
E         -     {
E         -         'name': 'multi_prompt_fragment',
E         -         'prompt_fragments': [
E         -             'b4887c00c11d318678012a003fc53203dae1f7a7337e58c982485dbe055d50fb',
E         -             '292244e938bf29eca2b7c584a4dab12f479293b2d8ff300343e1b61d30b5efc6',
E         -         ],
E         -         'system_fragments': [],
E         -     },
E               {
E                   'name': 'multi_system_fragment',
E                   'prompt_fragments': [],
E                   'system_fragments': [
E                       'b4887c00c11d318678012a003fc53203dae1f7a7337e58c982485dbe055d50fb',
E                       '292244e938bf29eca2b7c584a4dab12f479293b2d8ff300343e1b61d30b5efc6',
E                   ],
E               },
E         -     {
E         -         'name': 'both_fragments',
E         -         'prompt_fragments': [
E         -             'b4887c00c11d318678012a003fc53203dae1f7a7337e58c982485dbe055d50fb',
E         -             '292244e938bf29eca2b7c584a4dab12f479293b2d8ff300343e1b61d30b5efc6',
E         -         ],
E         -         'system_fragments': [
E         -             'de2dc9fbffbfd7e3760a19107f13dd6cdcdc78c577b71c58f645d77ec95015e3',
E         -             '7328249eecee2ec90891237050a7283050bd4560bc5d0bf3643663d340d44cfa',
E         -         ],
E         -     },
E           ]

tests/test_llm_logs.py:661: AssertionError
________________ test_logs_fragments[fragment_refs2-expected2] _________________

fragments_fixture = {'collected': {'both_fragments_id': {'both_fragments': '01kef3fzhvrzw3pmmep3qm48kr'}, 'multi_prompt_fragment_id': {'mu..>
fragment_refs = ['hash1', 'hash4']
expected = [{'name': 'both_fragments', 'prompt_fragments': ['b4887c00c11d318678012a003fc53203dae1f7a7337e58c982485dbe055d50fb', '...60a19107>

    @pytest.mark.parametrize(
        "fragment_refs,expected",
        (
            (
                ["hash1"],
                [
                    {
                        "name": "single_prompt_fragment",
                        "prompt_fragments": ["hash1"],
                        "system_fragments": [],
                    },
                    {
                        "name": "multi_prompt_fragment",
                        "prompt_fragments": ["hash1", "hash2"],
                        "system_fragments": [],
                    },
                    {
                        "name": "multi_system_fragment",
                        "prompt_fragments": [],
                        "system_fragments": ["hash1", "hash2"],
                    },
                    {
                        "name": "both_fragments",
                        "prompt_fragments": ["hash1", "hash2"],
                        "system_fragments": ["hash3", "hash4"],
                    },
                ],
            ),
            (
                ["alias_3"],
                [
                    {
                        "name": "both_fragments",
                        "prompt_fragments": ["hash1", "hash2"],
                        "system_fragments": ["hash3", "hash4"],
                    },
                    {
                        "name": "single_system_fragment_with_alias",
                        "prompt_fragments": [],
                        "system_fragments": ["hash4"],
                    },
                ],
            ),
            # Testing for AND condition
            (
                ["hash1", "hash4"],
                [
                    {
                        "name": "both_fragments",
                        "prompt_fragments": ["hash1", "hash2"],
                        "system_fragments": ["hash3", "hash4"],
                    },
                ],
            ),
        ),
    )
    def test_logs_fragments(fragments_fixture, fragment_refs, expected):
        fragments_log_path = fragments_fixture["path"]
        fragment_hashes_by_slug = fragments_fixture["fragment_hashes_by_slug"]
        runner = CliRunner()
        args = ["logs", "-d", fragments_log_path, "-n", "0"]
        for ref in fragment_refs:
            args.extend(["-f", ref])
        result = runner.invoke(cli, args + ["--json"], catch_exceptions=False)
        assert result.exit_code == 0
        output = result.output
        responses = json.loads(output)
        # Re-shape that to same shape as expected
        reshaped = [
            {
                "name": response["prompt"].replace("prompt: ", ""),
                "prompt_fragments": [
                    fragment["hash"] for fragment in response["prompt_fragments"]
                ],
                "system_fragments": [
                    fragment["hash"] for fragment in response["system_fragments"]
                ],
            }
            for response in responses
        ]
        # Replace aliases with hash IDs in expected
        for item in expected:
            item["prompt_fragments"] = [
                fragment_hashes_by_slug.get(ref, ref) for ref in item["prompt_fragments"]
            ]
            item["system_fragments"] = [
                fragment_hashes_by_slug.get(ref, ref) for ref in item["system_fragments"]
            ]
>       assert reshaped == expected
E       AssertionError: assert [] == [{'name': 'both_fragments', 'prompt_fragments': ['b4887c00c11d318678012a003fc53203dae1f7a7337e58c982485>
E
E         Right contains one more item: {'name': 'both_fragments', 'prompt_fragments': ['b4887c00c11d318678012a003fc53203dae1f7a7337e58c9824>
E
E         Full diff:
E         + []
E         - [
E         -     {
E         -         'name': 'both_fragments',
E         -         'prompt_fragments': [
E         -             'b4887c00c11d318678012a003fc53203dae1f7a7337e58c982485dbe055d50fb',
E         -             '292244e938bf29eca2b7c584a4dab12f479293b2d8ff300343e1b61d30b5efc6',
E         -         ],
E         -         'system_fragments': [
E         -             'de2dc9fbffbfd7e3760a19107f13dd6cdcdc78c577b71c58f645d77ec95015e3',
E         -             '7328249eecee2ec90891237050a7283050bd4560bc5d0bf3643663d340d44cfa',
E         -         ],
E         -     },
E         - ]

tests/test_llm_logs.py:661: AssertionError
________________________ test_expand_fragment_json[-e] _________________________

fragments_fixture = {'collected': {'both_fragments_id': {'both_fragments': '01kef3g1dn69wgtktensbg4tjq'}, 'multi_prompt_fragment_id': {'mu..>
arg = '-e'

    @pytest.mark.parametrize("arg", ("-e", "--expand"))
    def test_expand_fragment_json(fragments_fixture, arg):
        fragments_log_path = fragments_fixture["path"]
        runner = CliRunner()
        args = ["logs", "-d", fragments_log_path, "-f", "long_5", "--json"]
        # Without -e the JSON is truncated
        result = runner.invoke(cli, args, catch_exceptions=False)
        assert result.exit_code == 0
        data = json.loads(result.output)
>       fragment = data[0]["prompt_fragments"][0]["content"]
                   ^^^^^^^
E       IndexError: list index out of range

tests/test_llm_logs.py:869: IndexError
_____________________ test_expand_fragment_json[--expand] ______________________

fragments_fixture = {'collected': {'both_fragments_id': {'both_fragments': '01kef3g2ex4aps95yecec1jz7x'}, 'multi_prompt_fragment_id': {'mu..>
arg = '--expand'

    @pytest.mark.parametrize("arg", ("-e", "--expand"))
    def test_expand_fragment_json(fragments_fixture, arg):
        fragments_log_path = fragments_fixture["path"]
        runner = CliRunner()
        args = ["logs", "-d", fragments_log_path, "-f", "long_5", "--json"]
        # Without -e the JSON is truncated
        result = runner.invoke(cli, args, catch_exceptions=False)
        assert result.exit_code == 0
        data = json.loads(result.output)
>       fragment = data[0]["prompt_fragments"][0]["content"]
                   ^^^^^^^
E       IndexError: list index out of range

tests/test_llm_logs.py:869: IndexError
________________________ test_expand_fragment_markdown _________________________

fragments_fixture = {'collected': {'both_fragments_id': {'both_fragments': '01kef3g3ef7wah9pygj08s7ke4'}, 'multi_prompt_fragment_id': {'mu..>

    def test_expand_fragment_markdown(fragments_fixture):
        fragments_log_path = fragments_fixture["path"]
        fragment_hashes_by_slug = fragments_fixture["fragment_hashes_by_slug"]
        runner = CliRunner()
        args = ["logs", "-d", fragments_log_path, "-f", "long_5", "--expand"]
        result = runner.invoke(cli, args, catch_exceptions=False)
        assert result.exit_code == 0
        output = result.output
        interesting_bit = (
>           output.split("prompt: single_long_prompt_fragment_with_alias")[1]
            .split("## System")[0]
            .strip()
        )
E       IndexError: list index out of range

tests/test_llm_logs.py:890: IndexError
=========================== short test summary info ============================
FAILED tests/test_llm_logs.py::test_logs_fragments[fragment_refs0-expected0] - AssertionError: assert [{'name': 'multi_system_fragment', 'pr>

  At index 0 diff: {'name': 'multi_system_fragment', 'prompt_fragments': [], 'system_fragments': ['b4887c00c11d318678012a003fc53203dae1f7a73>
  Right contains 3 more items, first extra item: {'name': 'multi_prompt_fragment', 'prompt_fragments': ['b4887c00c11d318678012a003fc53203dae>

  Full diff:
    [
  -     {
  -         'name': 'single_prompt_fragment',
  -         'prompt_fragments': [
  -             'b4887c00c11d318678012a003fc53203dae1f7a7337e58c982485dbe055d50fb',
  -         ],
  -         'system_fragments': [],
  -     },
  -     {
  -         'name': 'multi_prompt_fragment',
  -         'prompt_fragments': [
  -             'b4887c00c11d318678012a003fc53203dae1f7a7337e58c982485dbe055d50fb',
  -             '292244e938bf29eca2b7c584a4dab12f479293b2d8ff300343e1b61d30b5efc6',
  -         ],
  -         'system_fragments': [],
  -     },
        {
            'name': 'multi_system_fragment',
            'prompt_fragments': [],
            'system_fragments': [
                'b4887c00c11d318678012a003fc53203dae1f7a7337e58c982485dbe055d50fb',
                '292244e938bf29eca2b7c584a4dab12f479293b2d8ff300343e1b61d30b5efc6',
            ],
        },
  -     {
  -         'name': 'both_fragments',
  -         'prompt_fragments': [
  -             'b4887c00c11d318678012a003fc53203dae1f7a7337e58c982485dbe055d50fb',
  -             '292244e938bf29eca2b7c584a4dab12f479293b2d8ff300343e1b61d30b5efc6',
  -         ],
  -         'system_fragments': [
  -             'de2dc9fbffbfd7e3760a19107f13dd6cdcdc78c577b71c58f645d77ec95015e3',
  -             '7328249eecee2ec90891237050a7283050bd4560bc5d0bf3643663d340d44cfa',
  -         ],
  -     },
    ]
FAILED tests/test_llm_logs.py::test_logs_fragments[fragment_refs2-expected2] - AssertionError: assert [] == [{'name': 'both_fragments', 'pro>

  Right contains one more item: {'name': 'both_fragments', 'prompt_fragments': ['b4887c00c11d318678012a003fc53203dae1f7a7337e58c982485dbe055>

  Full diff:
  + []
  - [
  -     {
  -         'name': 'both_fragments',
  -         'prompt_fragments': [
  -             'b4887c00c11d318678012a003fc53203dae1f7a7337e58c982485dbe055d50fb',
  -             '292244e938bf29eca2b7c584a4dab12f479293b2d8ff300343e1b61d30b5efc6',
  -         ],
  -         'system_fragments': [
  -             'de2dc9fbffbfd7e3760a19107f13dd6cdcdc78c577b71c58f645d77ec95015e3',
  -             '7328249eecee2ec90891237050a7283050bd4560bc5d0bf3643663d340d44cfa',
  -         ],
  -     },
  - ]
FAILED tests/test_llm_logs.py::test_expand_fragment_json[-e] - IndexError: list index out of range
FAILED tests/test_llm_logs.py::test_expand_fragment_json[--expand] - IndexError: list index out of range
FAILED tests/test_llm_logs.py::test_expand_fragment_markdown - IndexError: list index out of range
================ 5 failed, 453 passed, 11 deselected in 20.79s =================
error (ignored): error: interrupted by the user
bash-5.3$
```
### Additional context

_No response_

### System metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"darwin, nixpkgs"`
 - nixpkgs: `/nix/store/k6laq49cmzqx2v71jyhs61j7imaafa62-nixpkgs/nixpkgs`
```
### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/478104
