From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxscript: disable test broken by onnx 1.23
Date: Wed, 14 Oct 2026 15:15:31 +0000
Message-ID: <571841.rc4272658946@nixpkgs.nixlore.dev>
In-Reply-To: <571841.patch.e05b2b73d690@nixpkgs.nixlore.dev>
References: <571841@nixpkgs.nixlore.dev> <571841.patch.e05b2b73d690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571841#discussion_r4272658946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnxscript/default.nix b/pkgs/development/python-modules/onnxscript/default.nix
> @@ -91,6 +91,11 @@ buildPythonPackage (finalAttrs: {
>      # onnxruntime.capi.onnxruntime_pybind11_state.NotImplemented: [ONNXRuntimeError] : 9 :
>      # NOT_IMPLEMENTED : Could not find an implementation for SplitToSequence(11) node with name '_inlfunc_aten_split_with_sizes_n0'
>      "test_output_match_opinfo__split_with_sizes_cpu_bool"
> +
> +    # AssertionError: Not equal to tolerance rtol=1e-05, atol=0
> +    # The SpaceToDepth test function only implements the DCR mode, but is checked against every SpaceToDepth test case
> +    # shipped by onnx, which include test_spacetodepth_crd_mode_example since onnx 1.23.
> +    "test_onnxfns_space_to_depth"

In the future we probably want to use more disabledTestPaths to know when the test moves or vanishes entirey, eg:

``"tests/functions/onnxfns2_test.py::TestOnnxFns::test_onnxfns_space_to_depth"``
