From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: frigate
Date: Sat, 15 Nov 2025 11:26:43 +0000
Message-ID: <461064.c3536390631@nixpkgs.nixlore.dev>
In-Reply-To: <461064@nixpkgs.nixlore.dev>
References: <461064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461064#issuecomment-3536390631
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to update my NixOS server config to nixpkgs unstable, and noticed that frigate fails to build for me.

When checking out nixpkgs from HEAD and building, I get this error:

```
nix build .#frigate
error: builder for '/nix/store/6b6gxn4j7525nawy0gw8f29h8rb8sg0k-frigate-0.16.2.drv' failed with exit code 139;
       last 25 log lines:
       >   /build/frigate-0.16.2-source/frigate/test/test_object_detector.py:119: PydanticDeprecatedSince20: `parse_obj_as` is deprecated. Use `pydantic.TypeAdapter.validate_python` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.11/migration/
       >     test_cfg = parse_obj_as(DetectorConfig, {"type": "cpu", "model": {}})
       >
       > frigate/test/test_object_detector.py::TestLocalObjectDetector::test_detect_raw_given_tensor_input_should_call_api_detect_raw_with_transposed_tensor
       >   /build/frigate-0.16.2-source/frigate/test/test_object_detector.py:70: PydanticDeprecatedSince20: `parse_obj_as` is deprecated. Use `pydantic.TypeAdapter.validate_python` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.11/migration/
       >     test_cfg = parse_obj_as(DetectorConfig, {"type": "cpu", "model": {}})
       >
       > frigate/test/test_object_detector.py::TestLocalObjectDetector::test_detect_raw_given_tensor_input_should_return_api_detect_raw_result
       >   /build/frigate-0.16.2-source/frigate/test/test_object_detector.py:47: PydanticDeprecatedSince20: `parse_obj_as` is deprecated. Use `pydantic.TypeAdapter.validate_python` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.11/migration/
       >     detector_config=parse_obj_as(DetectorConfig, {"type": "cpu", "model": {}})
       >
       > frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
       > frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
       > frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
       > frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
       > frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
       > frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
       > frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
       > frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
       >   /build/frigate-0.16.2-source/frigate/test/test_object_detector.py:22: PydanticDeprecatedSince20: `parse_obj_as` is deprecated. Use `pydantic.TypeAdapter.validate_python` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.11/migration/
       >     test_cfg = parse_obj_as(
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =============== 165 passed, 1 deselected, 1931 warnings in 8.65s ===============
       > /nix/store/ab4v2qp7q426zrizz38d4jfx025xifdf-pytest-check-hook/nix-support/setup-hook: line 23:   543 Segmentation fault         (core dumped) /nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/bin/python3.13 "${flagsArray[@]}"
       For full logs, run:
         nix log /nix/store/6b6gxn4j7525nawy0gw8f29h8rb8sg0k-frigate-0.16.2.drv
```

Looking at my kernel log, I see:

```
kernel: python3.13[3989751]: segfault at 1c5000001d4 ip 00007ffddd1aa7c1 sp 00007fffffff0c80 error 4 in libtensorflow_framework.so.2[27a97c1,7ffddbc48000+16ac000>
```

So I think we probably still need to fix something here…?

#ZurichZHF
