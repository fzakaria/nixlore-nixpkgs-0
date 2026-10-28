From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.http-message-signatures: 2.0.1 -> 2.2.0
Date: Wed, 28 Oct 2026 15:35:46 +0000
Message-ID: <578443.c6473345663@nixpkgs.nixlore.dev>
In-Reply-To: <578443@nixpkgs.nixlore.dev>
References: <578443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578443#issuecomment-6473345663
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578443`
Commit: `e1ca4a14d36aeb85c4794a1dcc8e45d71941c683`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python313Packages.requests-http-signature
- python314Packages.requests-http-signature

  ✅ 2 packages built:

- python313Packages.http-message-signatures
- python314Packages.http-message-signatures

---

python313Packages.requests-http-signature
<pre>            if component_id not in self.derived_component_resolvers:
                raise HTTPMessageSignaturesException(f&quot;Unknown covered derived component name {component_id}&quot;)
            if self.message_type == &quot;response&quot; and component_id != &quot;@status&quot;:
&gt;               raise HTTPMessageSignaturesException(
                    f&#x27;Component &quot;{component_id}&quot; requires &quot;req&quot; in a response signature&#x27;
                )
E               http_message_signatures.exceptions.HTTPMessageSignaturesException: Component &quot;@method&quot; requires &quot;req&quot; in a response signature

/nix/store/zn62y41jhklgxn9m0n3sqvdw8zr4q0ca-python3.13-http-message-signatures-2.2.0/lib/python3.13/site-packages/http_message_signatures/resolvers.py:108: HTTPMessageSignaturesException
=============================== warnings summary ===============================
test/test.py:21
  /build/source/test/test.py:21: PytestCollectionWarning: cannot collect test class &#x27;TestAdapter&#x27; because it has a __init__ constructor (from: test/test.py)
    class TestAdapter(HTTPAdapter):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test.py::TestRequestsHTTPSignature::test_auto_cover_authorization_header - http_message_signatures.exceptions.HTTPMessageSignaturesException: Componen...
FAILED test/test.py::TestRequestsHTTPSignature::test_b21 - http_message_signatures.exceptions.HTTPMessageSignaturesException: Componen...
FAILED test/test.py::TestRequestsHTTPSignature::test_basic_statements - http_message_signatures.exceptions.HTTPMessageSignaturesException: Componen...
=================== 3 failed, 1 skipped, 1 warning in 0.19s ====================</pre>

python314Packages.requests-http-signature
<pre>            if component_id not in self.derived_component_resolvers:
                raise HTTPMessageSignaturesException(f&quot;Unknown covered derived component name {component_id}&quot;)
            if self.message_type == &quot;response&quot; and component_id != &quot;@status&quot;:
&gt;               raise HTTPMessageSignaturesException(
                    f&#x27;Component &quot;{component_id}&quot; requires &quot;req&quot; in a response signature&#x27;
                )
E               http_message_signatures.exceptions.HTTPMessageSignaturesException: Component &quot;@method&quot; requires &quot;req&quot; in a response signature

/nix/store/62lwigfk57yi2b7ri0slshp0kw8k6cyx-python3.14-http-message-signatures-2.2.0/lib/python3.14/site-packages/http_message_signatures/resolvers.py:108: HTTPMessageSignaturesException
=============================== warnings summary ===============================
test/test.py:21
  /build/source/test/test.py:21: PytestCollectionWarning: cannot collect test class &#x27;TestAdapter&#x27; because it has a __init__ constructor (from: test/test.py)
    class TestAdapter(HTTPAdapter):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test.py::TestRequestsHTTPSignature::test_auto_cover_authorization_header - http_message_signatures.exceptions.HTTPMessageSignaturesException: Componen...
FAILED test/test.py::TestRequestsHTTPSignature::test_b21 - http_message_signatures.exceptions.HTTPMessageSignaturesException: Componen...
FAILED test/test.py::TestRequestsHTTPSignature::test_basic_statements - http_message_signatures.exceptions.HTTPMessageSignaturesException: Componen...
=================== 3 failed, 1 skipped, 1 warning in 0.20s ====================</pre>
