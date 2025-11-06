From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pydantic: 2.11.7 -> 2.12.4
Date: Thu, 06 Nov 2025 00:45:59 +0000
Message-ID: <458731.c3494292309@nixpkgs.nixlore.dev>
In-Reply-To: <458731@nixpkgs.nixlore.dev>
References: <458731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458731#issuecomment-3494292309
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on python314.pkgs.pydantic
```pytb
__________________ test_pickle_model[NonImportableModel-True] __________________

model_type = <class 'tests.test_pickle.model_factory.<locals>.NonImportableModel'>
use_cloudpickle = True

    @pytest.mark.parametrize(
        'model_type,use_cloudpickle',
        [
            # Importable model can be pickled with either pickle or cloudpickle.
            (ImportableModel, False),
            (ImportableModel, True),
            # Locally-defined model can only be pickled with cloudpickle.
            pytest.param(model_factory(), True, marks=cloudpickle_pypy_xfail),
        ],
    )
    def test_pickle_model(model_type: type, use_cloudpickle: bool):
        if use_cloudpickle:
>           model_type = cloudpickle.loads(cloudpickle.dumps(model_type))
                                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/test_pickle.py:102: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/ljf0m7lls94hyqgngrpm3dv06h2dhpxq-python3.14-cloudpickle-3.1.1/lib/python3.14/site-packages/cloudpickle/cloudpickle.py:1537: in dumps
    cp.dump(obj)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <cloudpickle.cloudpickle.Pickler object at 0x7ffff33ff150>
obj = <class 'tests.test_pickle.model_factory.<locals>.NonImportableModel'>

    def dump(self, obj):
        try:
>           return super().dump(obj)
                   ^^^^^^^^^^^^^^^^^
E           TypeError: cannot pickle '_abc._abc_data' object
E           when serializing dict item '_abc_impl'
E           when serializing tuple item 0
E           when serializing cell reconstructor arguments
E           when serializing cell object
E           when serializing tuple item 0
E           when serializing dict item '__closure__'
E           when serializing tuple item 1
E           when serializing function state
E           when serializing function object
E           when serializing dict item '__annotate_func__'
E           when serializing tuple item 0
E           when serializing pydantic._internal._model_construction.ModelMetaclass state
E           when serializing pydantic._internal._model_construction.ModelMetaclass object

/nix/store/ljf0m7lls94hyqgngrpm3dv06h2dhpxq-python3.14-cloudpickle-3.1.1/lib/python3.14/site-packages/cloudpickle/cloudpickle.py:1303: TypeError
___________ test_pickle_nested_model[NonImportableNestedModel-True] ____________

model_type = <class 'tests.test_pickle.nested_model_factory.<locals>.NonImportableNestedModel'>
use_cloudpickle = True

    @pytest.mark.parametrize(
        'model_type,use_cloudpickle',
        [
            # Importable model can be pickled with either pickle or cloudpickle.
            (ImportableNestedModel, False),
            (ImportableNestedModel, True),
            # Locally-defined model can only be pickled with cloudpickle.
            pytest.param(nested_model_factory(), True, marks=cloudpickle_pypy_xfail),
        ],
    )
    def test_pickle_nested_model(model_type: type, use_cloudpickle: bool):
        if use_cloudpickle:
>           model_type = cloudpickle.loads(cloudpickle.dumps(model_type))
                                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/test_pickle.py:147: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/ljf0m7lls94hyqgngrpm3dv06h2dhpxq-python3.14-cloudpickle-3.1.1/lib/python3.14/site-packages/cloudpickle/cloudpickle.py:1537: in dumps
    cp.dump(obj)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <cloudpickle.cloudpickle.Pickler object at 0x7ffff0cd2de0>
obj = <class 'tests.test_pickle.nested_model_factory.<locals>.NonImportableNestedModel'>

    def dump(self, obj):
        try:
>           return super().dump(obj)
                   ^^^^^^^^^^^^^^^^^
E           TypeError: cannot pickle '_abc._abc_data' object
E           when serializing dict item '_abc_impl'
E           when serializing tuple item 0
E           when serializing cell reconstructor arguments
E           when serializing cell object
E           when serializing tuple item 0
E           when serializing dict item '__closure__'
E           when serializing tuple item 1
E           when serializing function state
E           when serializing function object
E           when serializing dict item '__annotate_func__'
E           when serializing tuple item 0
E           when serializing pydantic._internal._model_construction.ModelMetaclass state
E           when serializing pydantic._internal._model_construction.ModelMetaclass object

/nix/store/ljf0m7lls94hyqgngrpm3dv06h2dhpxq-python3.14-cloudpickle-3.1.1/lib/python3.14/site-packages/cloudpickle/cloudpickle.py:1303: TypeError
_ test_pickle_dataclass_nested_in_model[NonImportableNestedDataclassModel-True] _

model_type = <class 'tests.test_pickle.nested_dataclass_model_factory.<locals>.NonImportableNestedDataclassModel'>
use_cloudpickle = True

    @pytest.mark.parametrize(
        'model_type,use_cloudpickle',
        [
            # Importable model can be pickled with either pickle or cloudpickle.
            (ImportableNestedDataclassModel, False),
            (ImportableNestedDataclassModel, True),
            # Locally-defined model can only be pickled with cloudpickle.
            pytest.param(nested_dataclass_model_factory(), True, marks=cloudpickle_pypy_xfail),
        ],
    )
    def test_pickle_dataclass_nested_in_model(model_type: type, use_cloudpickle: bool):
        if use_cloudpickle:
>           model_type = cloudpickle.loads(cloudpickle.dumps(model_type))
                                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/test_pickle.py:278: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/ljf0m7lls94hyqgngrpm3dv06h2dhpxq-python3.14-cloudpickle-3.1.1/lib/python3.14/site-packages/cloudpickle/cloudpickle.py:1537: in dumps
    cp.dump(obj)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <cloudpickle.cloudpickle.Pickler object at 0x7ffff35eea80>
obj = <class 'tests.test_pickle.nested_dataclass_model_factory.<locals>.NonImportableNestedDataclassModel'>

    def dump(self, obj):
        try:
>           return super().dump(obj)
                   ^^^^^^^^^^^^^^^^^
E           TypeError: cannot pickle '_abc._abc_data' object
E           when serializing dict item '_abc_impl'
E           when serializing tuple item 0
E           when serializing cell reconstructor arguments
E           when serializing cell object
E           when serializing tuple item 0
E           when serializing dict item '__closure__'
E           when serializing tuple item 1
E           when serializing function state
E           when serializing function object
E           when serializing dict item '__annotate_func__'
E           when serializing tuple item 0
E           when serializing pydantic._internal._model_construction.ModelMetaclass state
E           when serializing pydantic._internal._model_construction.ModelMetaclass object

/nix/store/ljf0m7lls94hyqgngrpm3dv06h2dhpxq-python3.14-cloudpickle-3.1.1/lib/python3.14/site-packages/cloudpickle/cloudpickle.py:1303: TypeError
=========================== short test summary info ============================
FAILED tests/test_pickle.py::test_pickle_model[NonImportableModel-True] - TypeError: cannot pickle '_abc._abc_data' object
FAILED tests/test_pickle.py::test_pickle_nested_model[NonImportableNestedModel-True] - TypeError: cannot pickle '_abc._abc_data' object
FAILED tests/test_pickle.py::test_pickle_dataclass_nested_in_model[NonImportableNestedDataclassModel-True] - TypeError: cannot pickle '_abc._abc_data' object
=========== 3 failed, 5551 passed, 125 skipped, 24 xfailed in 24.00s ===========
```
