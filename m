From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chromadb: 1.3.5 -> 1.3.6
Date: Fri, 12 Dec 2025 03:02:38 +0000
Message-ID: <469975.r3570109199@nixpkgs.nixlore.dev>
In-Reply-To: <469975@nixpkgs.nixlore.dev>
References: <469975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469975#pullrequestreview-3570109199
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Test failure while building:
```sh
_ TestEmbeddingFunctionSchemas.test_embedding_function_config_roundtrip[simple_ef] _
[gw17] linux -- Python 3.13.9 /nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13

self = <test_embedding_function_schemas.TestEmbeddingFunctionSchemas object at 0x7fff27e4b9b0>
ef_name = 'simple_ef'
mock_embeddings = <function mock_embeddings.<locals>._mock_embeddings at 0x7fff231e9440>
mock_common_deps = <_pytest.monkeypatch.MonkeyPatch object at 0x7fff232eb820>

    @pytest.mark.parametrize("ef_name", get_embedding_function_names())
    def test_embedding_function_config_roundtrip(
        self,
        ef_name: str,
        mock_embeddings: Callable[[Documents], Embeddings],
        mock_common_deps: MonkeyPatch,
    ) -> None:
        """Test embedding function configuration roundtrip"""
        ef_class = known_embedding_functions[ef_name]

        # Create an autospec of the embedding function class
        mock_ef = create_autospec(ef_class, instance=True)

        # Mock the __call__ method
        mock_call = MagicMock(return_value=mock_embeddings(["test"]))
        mock_ef.__call__ = mock_call

        # For chroma-cloud-qwen, mock get_config to return valid data
        if ef_name == "chroma-cloud-qwen":
            from chromadb.utils.embedding_functions.chroma_cloud_qwen_embedding_function import (
                ChromaCloudQwenEmbeddingModel,
                CHROMA_CLOUD_QWEN_DEFAULT_INSTRUCTIONS,
            )

            mock_ef.get_config.return_value = {
                "api_key_env_var": "CHROMA_API_KEY",
                "model": ChromaCloudQwenEmbeddingModel.QWEN3_EMBEDDING_0p6B.value,
                "task": "nl_to_code",
                "instructions": CHROMA_CLOUD_QWEN_DEFAULT_INSTRUCTIONS,
            }

        # Mock the class constructor to return our mock instance
        mock_common_deps.setattr(
            ef_class, "__new__", lambda cls, *args, **kwargs: mock_ef
        )

        # Create instance with minimal args (constructor will be mocked)
        ef_instance = ef_class()

        # Get the config (this will use the real method)
        config = ef_instance.get_config()

        # Test recreation from config
        new_instance = ef_class.build_from_config(config)
        new_config = new_instance.get_config()

        # Configs should match
>       assert (
            config == new_config
        ), f"Configs don't match after recreation for {ef_name}"
E       AssertionError: Configs don't match after recreation for simple_ef
E       assert <MagicMock na...733784405200'> == {'dim': <Magi...33779855072'>}
E
E         Full diff:
E         + <MagicMock name='mock.get_config()' id='140733784405200'>
E         - {
E         -     'dim': <MagicMock name='mock.get_config().__getitem__()' id='140733779855072'>,
E         - }

chromadb/test/utils/test_embedding_function_schemas.py:82: AssertionError
```
Please check for a matching bug and file one if needed for chromadb. Then disable this test path.
