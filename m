From: =?utf-8?q?Andr=C3=A9_Lima?= <me@limwa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos-rebuild-ng: add type validator utility function
Date: Fri, 10 Apr 2026 02:45:13 +0000
Message-ID: <508503.patch.6054c8eaf102@nixpkgs.nixlore.dev>
In-Reply-To: <508503@nixpkgs.nixlore.dev>
References: <508503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508503/commits/6054c8eaf102efd6cb5721dd2560a88f43b2c701
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This utility function allows nixos-rebuild-ng to instantiate typed models from
untyped data, such as the data parsed from the command line arguments.
---
 .../src/nixos_rebuild/typing.py               | 113 ++++++++++++++++++
 .../ni/nixos-rebuild-ng/src/tests/helpers.py  |  12 ++
 .../nixos-rebuild-ng/src/tests/test_typing.py |  42 +++++++
 3 files changed, 167 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/typing.py
 create mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_typing.py

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/typing.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/typing.py
new file mode 100644
index 000000000000..91a26c704551
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/typing.py
@@ -0,0 +1,113 @@
+import dataclasses
+import types
+from collections.abc import Callable, Mapping
+from enum import Enum
+from typing import Any, Literal, get_origin
+
+
+def try_assign(
+    cls: type | types.UnionType,
+    value: Any,  # noqa: ANN401 - this function really accepts any value here
+) -> tuple[Literal[True], Any] | tuple[Literal[False], None]:
+    """
+    Check if a value is assignable to a type, and if so, return the value with the correct type.
+    """
+
+    origin = get_origin(cls)
+
+    if origin is None:
+        assert isinstance(cls, type), "Only basic types should have no origin"
+
+        if isinstance(value, cls):
+            return True, value
+
+        if issubclass(cls, Enum):
+            if value in cls:
+                return True, cls(value)
+
+        return False, None
+
+    if origin is types.UnionType:
+        assert isinstance(cls, types.UnionType), (
+            "Union types should have origin of UnionType"
+        )
+
+        for member in cls.__args__:
+            result = try_assign(member, value)
+            if result[0]:
+                return result
+
+        return False, None
+
+    raise NotImplementedError(f"Unsupported type: {cls}")
+
+
+def extract_init_fields(type_cls: type) -> list[dataclasses.Field[Any]]:
+    if not dataclasses.is_dataclass(type_cls):
+        raise TypeError("type_cls must be a dataclass")
+
+    extracted_fields = list[dataclasses.Field[Any]]()
+
+    for field in dataclasses.fields(type_cls):
+        if not field.init:
+            continue
+
+        if isinstance(field.type, str):
+            raise NotImplementedError(
+                f"String type annotations are not supported: {field.name} in {type_cls}"
+            )
+
+        extracted_fields.append(field)
+
+    return extracted_fields
+
+
+def create_type_validator[T](type_cls: type[T]) -> Callable[[Mapping[str, Any]], T]:
+    """
+    Create a function that takes a mapping of string keys to any values, and
+    returns an instance of the given type_cls.
+
+    If the values are not assignable to the types of the attributes of type_cls,
+    raises a TypeError with a detailed error message.
+    """
+
+    fields = extract_init_fields(type_cls)
+
+    def validate_python(args: Mapping[str, Any]) -> T:
+        typed_args = dict[str, Any]()
+        validation_errors = list[tuple[str, str]]()
+
+        for field in fields:
+            assert not isinstance(field.type, str), (
+                "String type annotations should have been rejected by extract_init_fields"
+            )
+
+            provided_value = None
+            if field.name in args:
+                provided_value = args.get(field.name)
+            elif field.default is not dataclasses.MISSING:
+                provided_value = field.default
+            elif field.default_factory is not dataclasses.MISSING:
+                provided_value = field.default_factory()
+
+            is_assignable, typed_value = try_assign(field.type, provided_value)
+
+            if not is_assignable:
+                validation_errors.append(
+                    (
+                        field.name,
+                        f"type {type(provided_value)} is not assignable to type {field.type}",
+                    )
+                )
+            else:
+                typed_args[field.name] = typed_value
+
+        if validation_errors:
+            raise TypeError(
+                f"Type validation of {type_cls} failed with the following errors:\n\n"
+                + "\n".join(f"  - {attr}: {error}" for attr, error in validation_errors)
+            )
+
+        return type_cls(**typed_args)
+
+    return validate_python
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/helpers.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/helpers.py
index f27e491a632d..50dd3a14970e 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/helpers.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/helpers.py
@@ -14,3 +14,15 @@ def get_qualified_name(
         f"Non-internal module '{name}' called with 'get_qualified_name'"
     )
     return name
+
+
+def assert_raises(
+    func: Callable[..., Any],
+    exception: type[BaseException] = Exception,
+) -> None:
+    try:
+        func()
+        raise AssertionError("Expected exception was not raised")
+    except exception as e:
+        if isinstance(e, AssertionError):
+            raise
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_typing.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_typing.py
new file mode 100644
index 000000000000..fe80d443657b
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_typing.py
@@ -0,0 +1,42 @@
+import enum
+from dataclasses import dataclass
+
+import nixos_rebuild.typing as t
+from tests import helpers
+
+
+def test_try_assign() -> None:
+    assert t.try_assign(int, 1) == (True, 1)
+    assert t.try_assign(str, True) == (False, None)
+    assert t.try_assign(str | bool, "foo") == (True, "foo")
+    assert t.try_assign(str | None, None) == (True, None)
+    assert t.try_assign(str | None, 123) == (False, None)
+
+    class MyEnum(enum.Enum):
+        A = "foo"
+        B = "bar"
+
+    assert t.try_assign(MyEnum, "foo") == (True, MyEnum.A)
+    assert t.try_assign(MyEnum, "baz") == (False, None)
+
+
+def test_create_type_validator() -> None:
+    @dataclass(kw_only=True)
+    class FooBar:
+        foo: str
+        bar: int = 0
+        baz: str | None
+
+    foobar_validator = t.create_type_validator(FooBar)
+    assert foobar_validator({"foo": "bar"}) == FooBar(foo="bar", bar=0, baz=None)
+    assert foobar_validator({"foo": "baz", "bar": 10}) == FooBar(
+        foo="baz", bar=10, baz=None
+    )
+    assert foobar_validator({"foo": "baz", "baz": "a str"}) == FooBar(
+        foo="baz", bar=0, baz="a str"
+    )
+
+    helpers.assert_raises(lambda: t.create_type_validator(int))
+    helpers.assert_raises(lambda: foobar_validator({"foo": 1}))
+    helpers.assert_raises(lambda: foobar_validator({"foo": "bar", "bar": "not an int"}))
+    helpers.assert_raises(lambda: foobar_validator({"foo": "bar", "baz": True}))
