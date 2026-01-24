From: "saltrocks" <saltrocks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pretix: relax django-otp version constraints
Date: Sat, 24 Jan 2026 12:29:22 +0000
Message-ID: <483342.c3794559334@nixpkgs.nixlore.dev>
In-Reply-To: <483342@nixpkgs.nixlore.dev>
References: <483342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483342#issuecomment-3794559334
X-GitHub-Login: saltrocks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483342`
Commit: `530e979e9866db4a83ae87cf403d086835223645`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- pretix
- pretix.dist

---

Error logs: `x86_64-linux`

pretix
<pre>src/tests/presale/test_event.py::EventIcalDownloadTest::test_no_date_to
src/tests/presale/test_event.py::EventIcalDownloadTest::test_timezone_header_footer
  /nix/store/zlcg403d89v2can2a1plclbqcxcif94x-python3.12-vobject-0.9.9/lib/python3.12/site-packages/vobject/icalendar.py:1751: PytzUsageWarning: The localize method is no longer necessary, as this time zone supports the fold attribute (PEP 495). For more details on migrating to a PEP 495-compliant implementation, see https://pytz-deprecation-shim.readthedocs.io/en/latest/migration.html
    return tzinfo.localize(datetime.datetime(year, month, day, hour, minute, second))

src/tests/presale/test_locale.py::LocaleTest::test_set_locale_cookie
src/tests/presale/test_event.py::EventLocaleTest::test_english_no_region_set
src/tests/presale/test_event.py::EventLocaleTest::test_english_region_US
src/tests/presale/test_event.py::EventLocaleTest::test_german_region_US
  /build/source/src/pretix/presale/views/locale.py:63: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    expires=(datetime.utcnow() + timedelta(seconds=max_age)).strftime(

src/tests/presale/test_widget.py::WidgetCartTest::test_iframe_entry_view_wrapper
  /build/source/src/pretix/presale/views/__init__.py:559: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    expires=(datetime.utcnow() + timedelta(seconds=max_age)).strftime(&#x27;%a, %d-%b-%Y %H:%M:%S GMT&#x27;),

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED src/tests/api/test_orders.py::test_orderposition_detail - AssertionError: assert {&#x27;addon_to&#x27;: ... &#x27;Peter&#x27;, ...} == {&#x27;id&#x27;: 1, &#x27;or...gi...
= 1 failed, 5642 passed, 19 skipped, 1 xfailed, 127 warnings, 3 rerun in 49.40s =</pre>
