From: "aHilsberg" <aHilsberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `runNixOSTest`: `QMPAPIError` parses QMP error responses incorrectly
Date: Wed, 23 Sep 2026 16:51:50 +0000
Message-ID: <566262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566262
X-GitHub-Login: aHilsberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

A valid QMP error response can therefore currently result in `RuntimeError("Malformed QMP API error response")`.

The implementation should extract the error information from the nested object, for example:

```python
error = message["error"]
self.class_name = error["class"]
self.description = error["desc"]
self.transaction_id = message.get("id")
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/566262
