From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf_25: fix GCC 15 compatibility
Date: Sat, 07 Mar 2026 20:55:11 +0000
Message-ID: <497545.c4017332351@nixpkgs.nixlore.dev>
In-Reply-To: <497545@nixpkgs.nixlore.dev>
References: <497545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497545#issuecomment-4017332351
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497545`
Commit: `0a4954dff6eebd825671e4a70ef50c4f1f26bb3f`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- dino
- kaidan
- libomemo-c
- psi-plus
- python314Packages.protobuf4
- python314Packages.protobuf4.dist
- qxmpp

  :white_check_mark: 8 packages built:

- mysql-shell (mysql-shell_8)
- mysql-shell-innovation
- ola
- protobuf_25
- protobuf_25.debug
- python313Packages.protobuf4
- python313Packages.protobuf4.dist
- qlcplus

---

Error logs: `x86_64-linux`

python314Packages.protobuf4
<pre>    warnings.warn(

google/protobuf/internal/json_format_test.py::JsonFormatTest::testAnyMessage
google/protobuf/internal/json_format_test.py::JsonFormatTest::testWellKnownInAnyMessage
google/protobuf/internal/symbol_database_test.py::SymbolDatabaseTest::testGetPrototype
google/protobuf/internal/text_format_test.py::Proto3Tests::testParseExpandedAnyListValue
google/protobuf/internal/text_format_test.py::Proto3Tests::testPrintAndParseMessageInvalidAny
google/protobuf/internal/text_format_test.py::Proto3Tests::testTopAnyMessage
  /build/source/python/google/protobuf/symbol_database.py:55: UserWarning: SymbolDatabase.GetPrototype() is deprecated. Please use message_factory.GetMessageClass() instead. SymbolDatabase.GetPrototype() will be removed soon.
    warnings.warn(&#x27;SymbolDatabase.GetPrototype() is deprecated. Please &#x27;

google/protobuf/internal/well_known_types_test.py::TimeUtilTest::testTimestampSerializeAndParse
  /build/source/python/google/protobuf/internal/well_known_types.py:174: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    self.FromDatetime(datetime.datetime.utcnow())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED google/protobuf/internal/json_format_test.py::JsonFormatTest::testInvalidTimestamp - AssertionError: &quot;Failed to parse value field: year (0 )?is out of range.&quot; d...
FAILED google/protobuf/internal/well_known_types_test.py::TimeUtilTest::testInvalidTimestamp - AssertionError: &quot;year (0 )?is out of range&quot; does not match &quot;year must be in...
===== 2 failed, 719 passed, 6 skipped, 4 deselected, 20 warnings in 43.88s =====</pre>
