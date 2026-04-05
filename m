From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.icalendar: 6.3.2 -> 7.1.2
Date: Sun, 05 Apr 2026 18:18:02 +0000
Message-ID: <493912.c4189302939@nixpkgs.nixlore.dev>
In-Reply-To: <493912@nixpkgs.nixlore.dev>
References: <493912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493912#issuecomment-4189302939
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493912`
Commit: `a4586198a0e52f2e55ec909776ac4e0df09da147`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- oncall
- oncall.dist

  :x: 27 packages failed to build:

- calendar-cli
- calendar-cli.dist
- errands
- gtg
- open-web-calendar
- open-web-calendar.dist
- python313Packages.caldav
- python313Packages.caldav.dist
- python313Packages.django-scheduler
- python313Packages.django-scheduler.dist
- python313Packages.icalendar-compatibility
- python313Packages.icalendar-compatibility.dist
- python314Packages.caldav
- python314Packages.caldav.dist
- python314Packages.django-scheduler
- python314Packages.django-scheduler.dist
- python314Packages.icalendar-compatibility
- python314Packages.icalendar-compatibility.dist
- tests.home-assistant-component-tests.caldav
- todoman
- todoman.dist
- todoman.doc
- todoman.man
- topydo
- topydo.dist
- xandikos
- xandikos.dist

  :white_check_mark: 65 packages built:

- autosuspend
- autosuspend.dist
- autosuspend.doc
- autosuspend.man
- calcure
- calcure.dist
- confy
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- home-assistant-custom-components.calendar_export
- home-assistant-custom-components.waste_collection_schedule
- ical2orgpy
- ical2orgpy.dist
- khal
- khal.dist
- khal.doc
- khal.man
- mutt-ics
- mutt-ics.dist
- python313Packages.bokeh-sampledata
- python313Packages.bokeh-sampledata.dist
- python313Packages.django-ical
- python313Packages.django-ical.dist
- python313Packages.hvplot
- python313Packages.hvplot.dist
- python313Packages.icalendar
- python313Packages.icalendar-searcher
- python313Packages.icalendar-searcher.dist
- python313Packages.icalendar.dist
- python313Packages.icalevents
- python313Packages.icalevents.dist
- python313Packages.intake
- python313Packages.intake.dist
- python313Packages.mergecal
- python313Packages.mergecal.dist
- python313Packages.recurring-ical-events
- python313Packages.recurring-ical-events.dist
- python313Packages.x-wr-timezone
- python313Packages.x-wr-timezone.dist
- python314Packages.bokeh-sampledata
- python314Packages.bokeh-sampledata.dist
- python314Packages.django-ical
- python314Packages.django-ical.dist
- python314Packages.hvplot
- python314Packages.hvplot.dist
- python314Packages.icalendar
- python314Packages.icalendar-searcher
- python314Packages.icalendar-searcher.dist
- python314Packages.icalendar.dist
- python314Packages.icalevents
- python314Packages.icalevents.dist
- python314Packages.intake
- python314Packages.intake.dist
- python314Packages.mergecal
- python314Packages.mergecal.dist
- python314Packages.recurring-ical-events
- python314Packages.recurring-ical-events.dist
- python314Packages.x-wr-timezone
- python314Packages.x-wr-timezone.dist
- tandoor-recipes
- timeline
- yokadi
- yokadi.dist

---

Error logs: `x86_64-linux`

python313Packages.django-scheduler
<pre>Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/v31sy0viji9m2bgk622r97a0sh6r8idy-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/setup.py&quot;
Running phase: patchPhase
applying patch /nix/store/c2fk2brwjarnrh0gg3vy8hq78b3zkm2w-index_together.patch
patching file schedule/models/calendars.py
Hunk #1 FAILED at 231.
1 out of 1 hunk FAILED -- saving rejects to file schedule/models/calendars.py.rej
patching file schedule/models/events.py
Hunk #1 FAILED at 92.
Hunk #2 FAILED at 571.
Hunk #3 FAILED at 594.
3 out of 3 hunks FAILED -- saving rejects to file schedule/models/events.py.rej</pre>

python313Packages.icalendar-compatibility
<pre>
        Attributes like ``.dt`` that the expected type would have
        raise :class:`~icalendar.error.BrokenCalendarProperty`
        with the original parse error chained. Private attributes
        (starting with ``_``) raise normal ``AttributeError`` to
        preserve ``getattr(..., default)`` patterns.
        &quot;&quot;&quot;
        if name.startswith(&quot;_&quot;):
            raise AttributeError(name)
&gt;       raise BrokenCalendarProperty(
            f&quot;Cannot access {name!r} on broken property &quot;
            f&quot;{self.property_name!r} (expected {self.expected_type!r}): &quot;
            f&quot;{self.parse_error}&quot;
        ) from self.parse_error
E       icalendar.error.BrokenCalendarProperty: Cannot access &#x27;longitude&#x27; on broken property &#x27;GEO&#x27; (expected &#x27;vGeo&#x27;): Expected &#x27;float;float&#x27; , got: 12/../../..,123

/nix/store/67h731y6zxv2831gw6nr7s23ki4r7zz7-python3.13-icalendar-7.0.3/lib/python3.13/site-packages/icalendar/prop/broken.py:53: BrokenCalendarProperty
=========================== short test summary info ============================
FAILED icalendar_compatibility/test/test_location.py::test_geo_location_is_also_escaped - icalendar.error.BrokenCalendarProperty: Cannot access &#x27;longitude&#x27; on broken...
========================= 1 failed, 77 passed in 0.75s =========================</pre>

python314Packages.icalendar-compatibility
<pre>
        Attributes like ``.dt`` that the expected type would have
        raise :class:`~icalendar.error.BrokenCalendarProperty`
        with the original parse error chained. Private attributes
        (starting with ``_``) raise normal ``AttributeError`` to
        preserve ``getattr(..., default)`` patterns.
        &quot;&quot;&quot;
        if name.startswith(&quot;_&quot;):
            raise AttributeError(name)
&gt;       raise BrokenCalendarProperty(
            f&quot;Cannot access {name!r} on broken property &quot;
            f&quot;{self.property_name!r} (expected {self.expected_type!r}): &quot;
            f&quot;{self.parse_error}&quot;
        ) from self.parse_error
E       icalendar.error.BrokenCalendarProperty: Cannot access &#x27;longitude&#x27; on broken property &#x27;GEO&#x27; (expected &#x27;vGeo&#x27;): Expected &#x27;float;float&#x27; , got: 12/../../..,123

/nix/store/xa8xgk00wqs3pdd0a6l67qhyv6qr9fga-python3.14-icalendar-7.0.3/lib/python3.14/site-packages/icalendar/prop/broken.py:53: BrokenCalendarProperty
=========================== short test summary info ============================
FAILED icalendar_compatibility/test/test_location.py::test_geo_location_is_also_escaped - icalendar.error.BrokenCalendarProperty: Cannot access &#x27;longitude&#x27; on broken...
========================= 1 failed, 77 passed in 0.75s =========================</pre>

todoman
<pre>
tests/test_cli.py::test_two_events
  /nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/inspect.py:924: DeprecationWarning: urwid.treetools is moved to urwid.widget.treetools
    if getattr(object, &#x27;__file__&#x27;, None):

tests/test_cli.py::test_two_events
  /nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/inspect.py:925: DeprecationWarning: urwid.treetools is moved to urwid.widget.treetools
    return object.__file__

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_formatter.py::test_humanized_date[CET-interval0] - AssertionError: assert &#x27;today&#x27; in &#x27;[ ] 1  19 hours ago Hi human! @default\n&#x27;
 +  where &#x27;[ ] 1  19 hours ago Hi human! @default\n&#x27; = &lt;Result okay&gt;.output
FAILED tests/test_formatter.py::test_humanized_date[CET-interval1] - AssertionError: assert &#x27;today&#x27; in &#x27;[ ] 1  19 hours ago Hi human! @default\n&#x27;
 +  where &#x27;[ ] 1  19 hours ago Hi human! @default\n&#x27; = &lt;Result okay&gt;.output
FAILED tests/test_formatter.py::test_humanized_date[HST-interval0] - AssertionError: assert &#x27;today&#x27; in &#x27;[ ] 1  8 hours ago Hi human! @default\n&#x27;
 +  where &#x27;[ ] 1  8 hours ago Hi human! @default\n&#x27; = &lt;Result okay&gt;.output
FAILED tests/test_formatter.py::test_humanized_date[HST-interval1] - AssertionError: assert &#x27;today&#x27; in &#x27;[ ] 1  8 hours ago Hi human! @default\n&#x27;
 +  where &#x27;[ ] 1  8 hours ago Hi human! @default\n&#x27; = &lt;Result okay&gt;.output
= 4 failed, 171 passed, 6 skipped, 10 deselected, 3 xfailed, 24 warnings in 6.22s =</pre>

topydo
<pre>    return func(*newargs, **newkeywargs)
  File &quot;/build/source/test/test_list_format.py&quot;, line 361, in test_list_format20
    self.assertEqual(self.output, result)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
AssertionError: &#x27;2 months ago, due a month ago, started a [66 chars]\n\n&#x27; != &#x27;3 months ago, due a month ago, started a [66 chars]\n\n&#x27;
- 2 months ago, due a month ago, started a month ago
? ^
+ 3 months ago, due a month ago, started a month ago
? ^
  today, due in 2 days, starts in a day
  4 months ago

----------------------------------------------------------------------
Ran 793 tests in 2.205s

FAILED (failures=4)</pre>

xandikos
<pre>adding &#x27;xandikos/store/memory.py&#x27;
adding &#x27;xandikos/store/vdir.py&#x27;
adding &#x27;xandikos/templates/collection.html&#x27;
adding &#x27;xandikos/templates/principal.html&#x27;
adding &#x27;xandikos/templates/root.html&#x27;
adding &#x27;xandikos-0.3.4.dist-info/licenses/AUTHORS&#x27;
adding &#x27;xandikos-0.3.4.dist-info/licenses/COPYING&#x27;
adding &#x27;xandikos-0.3.4.dist-info/METADATA&#x27;
adding &#x27;xandikos-0.3.4.dist-info/WHEEL&#x27;
adding &#x27;xandikos-0.3.4.dist-info/entry_points.txt&#x27;
adding &#x27;xandikos-0.3.4.dist-info/top_level.txt&#x27;
adding &#x27;xandikos-0.3.4.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built xandikos-0.3.4-py2.py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for xandikos-0.3.4-py2.py3-none-any.whl
  - icalendar&lt;7.0,&gt;=5.0.4 not satisfied by version 7.0.3</pre>
