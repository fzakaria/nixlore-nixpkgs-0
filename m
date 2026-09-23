From: "aHilsberg" <aHilsberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_fix(runNixOSTest):_QMPAPIError_constructor_refering?= =?utf-8?q?_to_wrong_fields_of_qmp_error_m=E2=80=A6?=
Date: Wed, 23 Sep 2026 16:59:52 +0000
Message-ID: <566264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566264
X-GitHub-Login: aHilsberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #566262
I did not run any tests.

---

# `runNixOSTest`

## `QMPAPIError` parses QMP error responses incorrectly

`QMPAPIError.__init__` currently checks that `"error"` is present in the QMP response, but then reads `"class"` and `"desc"` from the top-level object:

```python
assert "error" in message, "Not an error message!"
self.class_name = message["class"]
self.description = message["desc"]
self.transaction_id = message.get("id")
```

Current implementation: [nixpkgs `qmp.py` on GitHub](https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/test-driver/src/test_driver/machine/qmp.py#L14-L25)

According to the QEMU Machine Protocol specification ([[QEMU Machine Protocol Specification — Error responses](https://qemu.readthedocs.io/en/master/interop/qmp-spec.html#error)](https://qemu.readthedocs.io/en/master/interop/qmp-spec.html#error)), an error response has the form:

```json
{
  "error": {
    "class": "GenericError",
    "desc": "..."
  },
  "id": 1
}
```

In other words, `class` and `desc` are members of `message["error"]`, while `id` belongs to the outer response object. The specification also notes that `id` may be absent for errors occurring before QEMU can read it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566264
base-commit: 6eeeeabe3120daeb1d273810582d3eb7b5603f32
