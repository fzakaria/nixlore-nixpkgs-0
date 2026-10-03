From: "plant99" <plant99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydicom: Add stripExclude for data files in pydicom
Date: Sat, 03 Oct 2026 14:37:16 +0000
Message-ID: <569797.c5970166454@nixpkgs.nixlore.dev>
In-Reply-To: <569797@nixpkgs.nixlore.dev>
References: <569797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569797#issuecomment-5970166454
X-GitHub-Login: plant99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569797`
Commit: `2f438184930af9c7ba4ee89d756ca86dae89f72f`

---
### `aarch64-darwin`

  ❌ 13 packages failed to build:

- intensity-normalization
- python313Packages.deid
- python313Packages.intensity-normalization
- python313Packages.dicom2nifti
- python313Packages.pylibjpeg-rle
- python313Packages.tinygrad
- python313Packages.xnatpy
- python314Packages.deid
- python314Packages.dicom2nifti
- python314Packages.intensity-normalization
- python314Packages.pylibjpeg-rle
- python314Packages.tinygrad
- python314Packages.xnatpy

  ✅ 44 packages built:

- python313Packages.dcmstack
- python313Packages.dicom-numpy
- python313Packages.dicomweb-client
- python313Packages.dipy
- python313Packages.fslpy
- python313Packages.nibabel
- python313Packages.nipy
- python313Packages.nipype
- python313Packages.nitime
- python313Packages.nitransforms
- python313Packages.nilearn
- python313Packages.pybids
- python313Packages.pydicom
- python313Packages.pylibjpeg
- python313Packages.pynetdicom
- python313Packages.pyorthanc
- python313Packages.skggm
- python313Packages.spyder-kernels
- python313Packages.templateflow
- python313Packages.trx-python
- python314Packages.dcmstack
- python314Packages.dicom-numpy
- python313Packages.niworkflows
- python314Packages.dicomweb-client
- python314Packages.dipy
- python314Packages.fslpy
- python314Packages.nibabel
- python313Packages.heudiconv
- python314Packages.nipy
- python314Packages.nipype
- python314Packages.nitime
- python314Packages.nitransforms
- python314Packages.nilearn
- python314Packages.pybids
- python314Packages.pydicom
- python314Packages.pylibjpeg
- python314Packages.pynetdicom
- python314Packages.pyorthanc
- python314Packages.skggm
- python314Packages.spyder-kernels
- python314Packages.templateflow
- python314Packages.trx-python
- python314Packages.niworkflows
- python314Packages.heudiconv

---

Error logs: `aarch64-darwin`

intensity-normalization
<pre>&gt;           raise NormalizationError(f&quot;LSQ transform failed: {e}&quot;) from e
E           intensity_normalization.domain.exceptions.NormalizationError: LSQ transform failed: only 0-dimensional arrays can be converted to Python scalars

/nix/store/53jpvm7ihs2zbhzwj5apdirwhi1hk6v6-python3.14-intensity-normalization-3.0.1/lib/python3.14/site-packages/intensity_normalization/normalizers/population/lsq.py:77: NormalizationError
=============================== warnings summary ===============================
tests/test_normalizers.py::TestNyulNormalizer::test_fit_transform_multiple
tests/test_services.py::TestNormalizationService::test_normalize_multiple_images_population_method
  /nix/store/y19n8cq0ypv23vpnrdw6n2jxvs73vrir-python3.14-scipy-1.18.1/lib/python3.14/site-packages/scipy/interpolate/_interpolate.py:514: RuntimeWarning: invalid value encountered in divide
    ((x_new - x_lo)/(x_hi - x_lo))[:, None] * y_hi

tests/test_normalizers.py::TestNyulNormalizer::test_fit_transform_multiple
tests/test_services.py::TestNormalizationService::test_normalize_multiple_images_population_method
  /nix/store/y19n8cq0ypv23vpnrdw6n2jxvs73vrir-python3.14-scipy-1.18.1/lib/python3.14/site-packages/scipy/interpolate/_interpolate.py:515: RuntimeWarning: invalid value encountered in divide
    + ((x_hi - x_new)/(x_hi - x_lo))[:, None] * y_lo

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_normalizers.py::TestLSQNormalizer::test_fit_transform_multiple - intensity_normalization.domain.exceptions.NormalizationError: LSQ transform...
FAILED tests/test_services.py::TestIntegration::test_all_population_methods[lsq] - intensity_normalization.domain.exceptions.NormalizationError: LSQ transform...
=================== 2 failed, 69 passed, 4 warnings in 2.04s ===================</pre>

python313Packages.deid
<pre>FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_multiple_levels_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_one_level_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_one_level_one_occurrence - StopIteration
FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_single_named_field - StopIteration
FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_single_tag_field - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_multiple_levels_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_nested_named_field - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_one_level_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_one_level_one_occurrence - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_single_named_field - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_single_tag_field - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_multiple_levels_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_nested_named_field - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_one_level_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_one_level_one_occurrence - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_single_named_field - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_single_tag_field - StopIteration
FAILED deid/tests/test_utils_files.py::TestDicom::test_get_files - AssertionError: 0 != 2
FAILED deid/tests/test_utils_files.py::TestDicom::test_get_files_as_list - AssertionError: 0 != 2
============ 221 failed, 30 passed, 1 skipped, 3 warnings in 8.90s =============</pre>

python313Packages.intensity-normalization
<pre>&gt;           raise NormalizationError(f&quot;LSQ transform failed: {e}&quot;) from e
E           intensity_normalization.domain.exceptions.NormalizationError: LSQ transform failed: only 0-dimensional arrays can be converted to Python scalars

/nix/store/w3b35q2hwk9pgd5qcdsyp0hbim0kkwqq-python3.13-intensity-normalization-3.0.1/lib/python3.13/site-packages/intensity_normalization/normalizers/population/lsq.py:77: NormalizationError
=============================== warnings summary ===============================
tests/test_normalizers.py::TestNyulNormalizer::test_fit_transform_multiple
tests/test_services.py::TestNormalizationService::test_normalize_multiple_images_population_method
  /nix/store/8xmglx4wnpv6c1m4zxkzj5w98v073pf2-python3.13-scipy-1.18.1/lib/python3.13/site-packages/scipy/interpolate/_interpolate.py:514: RuntimeWarning: invalid value encountered in divide
    ((x_new - x_lo)/(x_hi - x_lo))[:, None] * y_hi

tests/test_normalizers.py::TestNyulNormalizer::test_fit_transform_multiple
tests/test_services.py::TestNormalizationService::test_normalize_multiple_images_population_method
  /nix/store/8xmglx4wnpv6c1m4zxkzj5w98v073pf2-python3.13-scipy-1.18.1/lib/python3.13/site-packages/scipy/interpolate/_interpolate.py:515: RuntimeWarning: invalid value encountered in divide
    + ((x_hi - x_new)/(x_hi - x_lo))[:, None] * y_lo

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_normalizers.py::TestLSQNormalizer::test_fit_transform_multiple - intensity_normalization.domain.exceptions.NormalizationError: LSQ transform...
FAILED tests/test_services.py::TestIntegration::test_all_population_methods[lsq] - intensity_normalization.domain.exceptions.NormalizationError: LSQ transform...
=================== 2 failed, 69 passed, 4 warnings in 2.42s ===================</pre>

python313Packages.pylibjpeg-rle
<pre>    INDEX_LEE = get_indexed_datasets(&quot;1.2.840.10008.1.2.1&quot;)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/8nqys3kmxzp7cxz8qhd8x928mpldsh0x-python3.13-pylibjpeg-data-unstable-2024-03-28/lib/python3.13/site-packages/ljdata/manager.py:79: in get_indexed_datasets
    index[fname][&quot;ds&quot;] = dcmread(fpath)
                         ^^^^^^^^^^^^^^
/nix/store/22ik0vwgkslssxs394y52klp7k2d9kmp-python3.13-pydicom-3.0.2/lib/python3.13/site-packages/pydicom/filereader.py:1078: in dcmread
    dataset = read_partial(
/nix/store/22ik0vwgkslssxs394y52klp7k2d9kmp-python3.13-pydicom-3.0.2/lib/python3.13/site-packages/pydicom/filereader.py:839: in read_partial
    preamble = read_preamble(fileobj, force)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/22ik0vwgkslssxs394y52klp7k2d9kmp-python3.13-pydicom-3.0.2/lib/python3.13/site-packages/pydicom/filereader.py:784: in read_preamble
    raise InvalidDicomError(
E   pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Information header or the &#x27;DICM&#x27; prefix is missing from the header. Use force=True to force reading.
=========================== short test summary info ============================
ERROR tests/test_decode.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
ERROR tests/test_encode.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
ERROR tests/test_handler.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
ERROR tests/test_utils.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 4 errors in 1.82s ===============================</pre>

python313Packages.tinygrad
<pre>       [1.76177, 2.18215, 2.11178, ..., 2.72699, 0.80522, 2.00014],...
FAILED test/backend/test_multitensor.py::TestMultiTensor::test_allreduce_ring_jit - AssertionError:
Arrays are not almost equal to 5 decimals

Mismatched elements: 16384 / 65536 (25%)
First 5 mismatches are at indices:
 [0, 0]: 2.1290979385375977 (ACTUAL), 2.0502443313598633 (DESIRED)
 [0, 1]: 1.42476487159729 (ACTUAL), 2.54945707321167 (DESIRED)
 [0, 2]: 2.689070701599121 (ACTUAL), 2.805811882019043 (DESIRED)
 [0, 3]: 2.326850414276123 (ACTUAL), 1.9193891286849976 (DESIRED)
 [0, 4]: 2.5523970127105713 (ACTUAL), 1.4199696779251099 (DESIRED)
Max absolute difference among violations: 3.6991942
Max relative difference among violations: 17.22415
 ACTUAL: array([[2.1291 , 1.42476, 2.68907, ..., 1.48683, 1.55851, 1.85465],
       [2.65343, 1.29473, 2.37322, ..., 3.35357, 1.9846 , 2.07626],
       [2.26001, 1.71923, 2.11156, ..., 1.57586, 2.207  , 1.83966],...
 DESIRED: array([[2.05024, 2.54946, 2.80581, ..., 2.08809, 1.61605, 1.60382],
       [2.49597, 2.70828, 2.3259 , ..., 1.65555, 1.45411, 2.25418],
       [1.76171, 2.53401, 1.94999, ..., 2.59941, 1.57221, 0.46416],...
= 4 failed, 4285 passed, 710 skipped, 36 xfailed, 36 warnings in 456.92s (0:07:36) =</pre>

python313Packages.xnatpy
<pre>Traceback (most recent call last):
  File &quot;/nix/store/ydlh8id2c98nnlhiy87hwhalg501p1j5-python3-3.13.15/lib/python3.13/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/ydlh8id2c98nnlhiy87hwhalg501p1j5-python3-3.13.15/lib/python3.13/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/ydlh8id2c98nnlhiy87hwhalg501p1j5-python3-3.13.15/lib/python3.13/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/ydlh8id2c98nnlhiy87hwhalg501p1j5-python3-3.13.15/lib/python3.13/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for xnatpy</pre>

python314Packages.deid
<pre>FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_multiple_levels_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_one_level_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_one_level_one_occurrence - StopIteration
FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_single_named_field - StopIteration
FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_single_tag_field - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_multiple_levels_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_nested_named_field - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_one_level_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_one_level_one_occurrence - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_single_named_field - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_single_tag_field - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_multiple_levels_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_nested_named_field - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_one_level_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_one_level_one_occurrence - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_single_named_field - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_single_tag_field - StopIteration
FAILED deid/tests/test_utils_files.py::TestDicom::test_get_files - AssertionError: 0 != 2
FAILED deid/tests/test_utils_files.py::TestDicom::test_get_files_as_list - AssertionError: 0 != 2
============ 221 failed, 30 passed, 1 skipped, 3 warnings in 10.64s ============</pre>

python314Packages.intensity-normalization
<pre>&gt;           raise NormalizationError(f&quot;LSQ transform failed: {e}&quot;) from e
E           intensity_normalization.domain.exceptions.NormalizationError: LSQ transform failed: only 0-dimensional arrays can be converted to Python scalars

/nix/store/zc8vn9almsmsy8a2lrawr3fvbc6046c0-python3.14-intensity-normalization-3.0.1/lib/python3.14/site-packages/intensity_normalization/normalizers/population/lsq.py:77: NormalizationError
=============================== warnings summary ===============================
tests/test_normalizers.py::TestNyulNormalizer::test_fit_transform_multiple
tests/test_services.py::TestNormalizationService::test_normalize_multiple_images_population_method
  /nix/store/y19n8cq0ypv23vpnrdw6n2jxvs73vrir-python3.14-scipy-1.18.1/lib/python3.14/site-packages/scipy/interpolate/_interpolate.py:514: RuntimeWarning: invalid value encountered in divide
    ((x_new - x_lo)/(x_hi - x_lo))[:, None] * y_hi

tests/test_normalizers.py::TestNyulNormalizer::test_fit_transform_multiple
tests/test_services.py::TestNormalizationService::test_normalize_multiple_images_population_method
  /nix/store/y19n8cq0ypv23vpnrdw6n2jxvs73vrir-python3.14-scipy-1.18.1/lib/python3.14/site-packages/scipy/interpolate/_interpolate.py:515: RuntimeWarning: invalid value encountered in divide
    + ((x_hi - x_new)/(x_hi - x_lo))[:, None] * y_lo

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_normalizers.py::TestLSQNormalizer::test_fit_transform_multiple - intensity_normalization.domain.exceptions.NormalizationError: LSQ transform...
FAILED tests/test_services.py::TestIntegration::test_all_population_methods[lsq] - intensity_normalization.domain.exceptions.NormalizationError: LSQ transform...
=================== 2 failed, 69 passed, 4 warnings in 3.02s ===================</pre>

python314Packages.pylibjpeg-rle
<pre>    INDEX_LEE = get_indexed_datasets(&quot;1.2.840.10008.1.2.1&quot;)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/fvr705cr6fy5xdwd9r9088970zhqrryf-python3.14-pylibjpeg-data-unstable-2024-03-28/lib/python3.14/site-packages/ljdata/manager.py:79: in get_indexed_datasets
    index[fname][&quot;ds&quot;] = dcmread(fpath)
                         ^^^^^^^^^^^^^^
/nix/store/lwab2k4rqxk71mw9f8vv29gdrgc4yw8j-python3.14-pydicom-3.0.2/lib/python3.14/site-packages/pydicom/filereader.py:1078: in dcmread
    dataset = read_partial(
/nix/store/lwab2k4rqxk71mw9f8vv29gdrgc4yw8j-python3.14-pydicom-3.0.2/lib/python3.14/site-packages/pydicom/filereader.py:839: in read_partial
    preamble = read_preamble(fileobj, force)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/lwab2k4rqxk71mw9f8vv29gdrgc4yw8j-python3.14-pydicom-3.0.2/lib/python3.14/site-packages/pydicom/filereader.py:784: in read_preamble
    raise InvalidDicomError(
E   pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Information header or the &#x27;DICM&#x27; prefix is missing from the header. Use force=True to force reading.
=========================== short test summary info ============================
ERROR tests/test_decode.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
ERROR tests/test_encode.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
ERROR tests/test_handler.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
ERROR tests/test_utils.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 4 errors in 1.91s ===============================</pre>

python314Packages.tinygrad
<pre>      llvm.LLVMDisposePassBuilderOptions(self.pbo)
                                         ^^^^^^^^
  AttributeError: &#x27;CPULLVMCompiler&#x27; object has no attribute &#x27;pbo&#x27;

    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

test/backend/test_ops.py::TestOps::test_minimum
test/backend/test_ops.py::TestOps::test_minimum
  /nix/var/nix/builds/nix-69423-2062061410/source/tinygrad/uop/ops.py:941: DeprecationWarning: Bitwise inversion &#x27;~&#x27; on bool is deprecated and will be removed in Python 3.16. This returns the bitwise inversion of the underlying int object and is usually not what you expect from negating a bool. Use the &#x27;not&#x27; operator for boolean negation or ~int(x) if you really want the bitwise inversion of the underlying int.
    if self.op is Ops.XOR and s1_vmin == s1_vmax == -1 and isinstance(s0_vmin, int) and isinstance(s0_vmax, int): return ~s0_vmax, ~s0_vmin

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/amd/test_mockgpu_invalid.py::TestMockGPUInvalidInstruction::test_unsupported_instruction_raises - AssertionError: 10.144759832881391 not less than 9.0 : should exit immediately on emulator exception, took 10.1s
FAILED test/backend/test_dtype.py::TestFp8sConversions::test_float_to_fp8e4m3_extreme_values - AssertionError:
Items are not equal:
 ACTUAL: 127
 DESIRED: 126
= 2 failed, 4287 passed, 710 skipped, 36 xfailed, 36 warnings in 439.06s (0:07:19) =</pre>

python314Packages.xnatpy
<pre>Traceback (most recent call last):
  File &quot;/nix/store/0kcws5blwbdyxqxjd1w8hjipz61xny3k-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/0kcws5blwbdyxqxjd1w8hjipz61xny3k-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/0kcws5blwbdyxqxjd1w8hjipz61xny3k-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/0kcws5blwbdyxqxjd1w8hjipz61xny3k-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for xnatpy</pre>
