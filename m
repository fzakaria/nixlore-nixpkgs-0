From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-i18nfield: 1.10.2 -> 1.11.0
Date: Wed, 24 Sep 2025 06:32:34 +0000
Message-ID: <440363.c3326747816@nixpkgs.nixlore.dev>
In-Reply-To: <440363@nixpkgs.nixlore.dev>
References: <440363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440363#issuecomment-3326747816
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 20 minutes after I fixed up this PR

Just to clarify, I had only seen your comment here *after* I merged that other PR, too, so that was based on the same result I had earlier.

---

Also my previous mention of staging-next is not the full story:

While I can pull `pretix` from cache on master right now, when I do `--check`, it is **still** failing the build in the check phase for me. So that failure is very consistent.
```
=================================== FAILURES ===================================
__________________________ test_orderposition_detail ___________________________
[gw14] linux -- Python 3.13.7 /nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13

token_client = <rest_framework.test.APIClient object at 0x7fffe051b490>
organizer = <Organizer: Dummy>, event = <Event: Dummy>
order = <Order: DUMMY-FOO>, item = <Item: Budget Ticket>
question = <Question: T-Shirt size>

    @pytest.mark.django_db
    def test_orderposition_detail(token_client, organizer, event, order, item, question):
        res = dict(TEST_ORDERPOSITION_RES)
        with scopes_disabled():
            op = order.positions.first()
            res["print_logs"][0]["id"] = op.print_logs.first().pk
        res["id"] = op.pk
        res["item"] = item.pk
        res["answers"][0]["question"] = question.pk
        resp = token_client.get('/api/v1/organizers/{}/events/{}/orderpositions/{}/'.format(organizer.slug, event.slug,
                                                                                            op.pk))
        assert resp.status_code == 200
>       assert res == resp.data
E       AssertionError: assert {'addon_to': ... 'Peter', ...} == {'id': 1, 'or...gin_data': {}}
E
E         Omitting 35 identical items, use -vv to show
E         Differing items:
E         {'print_logs': [{'datetime': '2017-12-01T12:00:00Z', 'device_id': -1, 'id': 1, 'info': {'cashier': 1234}, ...}]} != {'print_logs': [{'datetime': '201>
E         Use -v to get more diff

src/tests/api/test_orders.py:1145: AssertionError
=============================== warnings summary ===============================
../../nix/store/z4mr94bcmzag5fd060zhvbx2dk84gg92-python3.13-vat-moss-0.11.0/lib/python3.13/site-packages/vat_moss/exchange_rates.py:5: 33 warnings
  /nix/store/z4mr94bcmzag5fd060zhvbx2dk84gg92-python3.13-vat-moss-0.11.0/lib/python3.13/site-packages/vat_moss/exchange_rates.py:5: DeprecationWarning: cgi was>
    import cgi

src/pretix/plugins/banktransfer/signals.py:76: 33 warnings
  /build/source/src/pretix/plugins/banktransfer/signals.py:76: DeprecationWarning: This signal will soon be only available for plugins that declare to be organ>
    @receiver(nav_organizer, dispatch_uid="payment_banktransfer_organav")

src/pretix/plugins/stripe/signals.py:173: 33 warnings
  /build/source/src/pretix/plugins/stripe/signals.py:173: DeprecationWarning: This signal will soon be only available for plugins that declare to be organizer->
    @receiver(nav_organizer, dispatch_uid="stripe_nav_organizer")

src/pretix/plugins/ticketoutputpdf/signals.py:58: 33 warnings
  /build/source/src/pretix/plugins/ticketoutputpdf/signals.py:58: DeprecationWarning: This signal will soon be only available for plugins that declare to be or>
    @receiver(register_multievent_data_exporters, dispatch_uid="dataexport_multievent_pdf")

src/tests/presale/test_event.py::EventIcalDownloadTest::test_include_timezone
src/tests/presale/test_event.py::EventIcalDownloadTest::test_no_date_to
src/tests/presale/test_event.py::EventIcalDownloadTest::test_timezone_header_footer
  /nix/store/rq1yxjh5rkjwr4hiiqf8lxprvjcvv0x6-python3.13-vobject-0.9.9/lib/python3.13/site-packages/vobject/icalendar.py:343: PytzUsageWarning: The zone attrib>
    if hasattr(tzinfo, 'zone'):

src/tests/presale/test_event.py::EventIcalDownloadTest::test_include_timezone
src/tests/presale/test_event.py::EventIcalDownloadTest::test_no_date_to
src/tests/presale/test_event.py::EventIcalDownloadTest::test_timezone_header_footer
  /nix/store/rq1yxjh5rkjwr4hiiqf8lxprvjcvv0x6-python3.13-vobject-0.9.9/lib/python3.13/site-packages/vobject/icalendar.py:344: PytzUsageWarning: The zone attrib>
    return toUnicode(tzinfo.zone)

src/tests/presale/test_event.py::EventIcalDownloadTest::test_include_timezone
src/tests/presale/test_event.py::EventIcalDownloadTest::test_no_date_to
src/tests/presale/test_event.py::EventIcalDownloadTest::test_timezone_header_footer
  /nix/store/rq1yxjh5rkjwr4hiiqf8lxprvjcvv0x6-python3.13-vobject-0.9.9/lib/python3.13/site-packages/vobject/icalendar.py:1751: PytzUsageWarning: The localize m>
    return tzinfo.localize(datetime.datetime(year, month, day, hour, minute, second))

src/tests/presale/test_event.py::EventLocaleTest::test_english_no_region_set
src/tests/presale/test_event.py::EventLocaleTest::test_english_region_US
src/tests/presale/test_event.py::EventLocaleTest::test_german_region_US
src/tests/presale/test_locale.py::LocaleTest::test_set_locale_cookie
  /build/source/src/pretix/presale/views/locale.py:63: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future versi>
    expires=(datetime.utcnow() + timedelta(seconds=max_age)).strftime(

src/tests/presale/test_widget.py::WidgetCartTest::test_iframe_entry_view_wrapper
  /build/source/src/pretix/presale/views/__init__.py:503: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future ve>
    expires=(datetime.utcnow() + timedelta(seconds=max_age)).strftime('%a, %d-%b-%Y %H:%M:%S GMT'),

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED src/tests/api/test_orders.py::test_orderposition_detail - AssertionError: assert {'addon_to': ... 'Peter', ...} == {'id': 1, 'or...gi...
= 1 failed, 5553 passed, 18 skipped, 1 xfailed, 146 warnings, 3 rerun in 83.14s (0:01:23) =
```
