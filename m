From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_ceph:_20.2.3_->_20.2.4_(=E2=84=962)?=
Date: Mon, 07 Sep 2026 03:18:00 +0000
Message-ID: <560576.c5564540905@nixpkgs.nixlore.dev>
In-Reply-To: <560576@nixpkgs.nixlore.dev>
References: <560576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560576#issuecomment-5564540905
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reasons that are ever so slightly beyond me I got build failures for `/nix/store/53lr620hwwbcn6yl87rpvwnxrklyksxy-python3.12-django-5.2.17.drv` on my build server, while the build passed fine locally. Retries via Hydra got the same failure, retry via `nom build` got a different failure, and a final run without any other load on the host passed.
Sounds like flakey tests to me, but I'm not too sure.
Anyway, it built now, so that's that.

test failures
Within Hydra (with other builds in parallel):
```text
======================================================================
FAIL: test_media_root_pathlib (model_fields.test_filefield.FileFieldTests.test_media_root_pathlib)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/9ka5lknbqqg6nzs3zp6qyncf1k3ayz97-python3-3.12.14/lib/python3.12/unittest/case.py", line 58, in testPartExecutor
    yield
  File "/nix/store/9ka5lknbqqg6nzs3zp6qyncf1k3ayz97-python3-3.12.14/lib/python3.12/unittest/case.py", line 634, in run
    self._callTestMethod(testMethod)
    ^^^^^^^^^^^^^^^^^
  File "/nix/store/9ka5lknbqqg6nzs3zp6qyncf1k3ayz97-python3-3.12.14/lib/python3.12/unittest/case.py", line 589, in _callTestMethod
    if method() is not None:
    ^^^^^^^^^^^^^^^^^
  File "/build/source/tests/model_fields/test_filefield.py", line 146, in test_media_root_pathlib
    self.assertIs(
  File "/nix/store/9ka5lknbqqg6nzs3zp6qyncf1k3ayz97-python3-3.12.14/lib/python3.12/unittest/case.py", line 1166, in assertIs
    self.fail(self._formatMessage(msg, standardMsg))
    ^^^^^^^^^^^^^^^^^
  File "/nix/store/9ka5lknbqqg6nzs3zp6qyncf1k3ayz97-python3-3.12.14/lib/python3.12/unittest/case.py", line 715, in fail
    raise self.failureException(msg)
    ^^^^^^^^^^^^^^^^^
AssertionError: False is not True

======================================================================
FAIL: test_crafted_xml_performance (serializers.test_deserialization.TestDeserializer.test_crafted_xml_performance) [varying depth, varying length]
The time to process invalid inputs is not quadratic.
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/9ka5lknbqqg6nzs3zp6qyncf1k3ayz97-python3-3.12.14/lib/python3.12/unittest/case.py", line 58, in testPartExecutor
    yield
  File "/nix/store/9ka5lknbqqg6nzs3zp6qyncf1k3ayz97-python3-3.12.14/lib/python3.12/unittest/case.py", line 539, in subTest
    yield
  File "/build/source/tests/serializers/test_deserialization.py", line 182, in assertFactor
    self.assertLessEqual(sum(factors) / len(factors), factor)
    ^^^^^^^^^^^^^^^^^
  File "/nix/store/9ka5lknbqqg6nzs3zp6qyncf1k3ayz97-python3-3.12.14/lib/python3.12/unittest/case.py", line 1263, in assertLessEqual
    self.fail(self._formatMessage(msg, standardMsg))
    ^^^^^^^^^^^^^^^^^
  File "/nix/store/9ka5lknbqqg6nzs3zp6qyncf1k3ayz97-python3-3.12.14/lib/python3.12/unittest/case.py", line 715, in fail
    raise self.failureException(msg)
    ^^^^^^^^^^^^^^^^^
AssertionError: 2.146740790078818 not less than or equal to 2

----------------------------------------------------------------------
Ran 18166 tests in 467.112s
```
Running manually:
```text
======================================================================
ERROR: test_assignment_to_None (model_fields.test_imagefield.ImageFieldDimensionsFirstTests.test_assignment_to_None)
Assigning ImageField to None clears dimensions.
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/9ka5lknbqqg6nzs3zp6qyncf1k3ayz97-python3-3.12.14/lib/python3.12/unittest/case.py", line 58, in testPartExecutor
    yield
  File "/nix/store/9ka5lknbqqg6nzs3zp6qyncf1k3ayz97-python3-3.12.14/lib/python3.12/unittest/case.py", line 671, in doCleanups
    self._callCleanup(function, *args, **kwargs)
    ^^^^^^^^^^^^^^^^^
  File "/nix/store/9ka5lknbqqg6nzs3zp6qyncf1k3ayz97-python3-3.12.14/lib/python3.12/unittest/case.py", line 597, in _callCleanup
    function(*args, **kwargs)
    ^^^^^^^^^^^^^^^^^
  File "/nix/store/9ka5lknbqqg6nzs3zp6qyncf1k3ayz97-python3-3.12.14/lib/python3.12/shutil.py", line 759, in rmtree
    _rmtree_safe_fd(stack, onexc)
    ^^^^^^^^^^^^^^^^^
  File "/nix/store/9ka5lknbqqg6nzs3zp6qyncf1k3ayz97-python3-3.12.14/lib/python3.12/shutil.py", line 703, in _rmtree_safe_fd
    onexc(func, path, err)
    ^^^^^^^^^^^^^^^^^
  File "/nix/store/9ka5lknbqqg6nzs3zp6qyncf1k3ayz97-python3-3.12.14/lib/python3.12/shutil.py", line 662, in _rmtree_safe_fd
    os.rmdir(name, dir_fd=dirfd)
    ^^^^^^^^^^^^^^^^^
OSError: [Errno 39] Directory not empty: '/build/django_0w8e_qbd/tmpl392h40i'

----------------------------------------------------------------------
```
