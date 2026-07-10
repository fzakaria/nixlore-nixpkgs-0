From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ical: 13.3.0 -> 14.0.1, python3Packages.gcal-sync: 9.0.0 -> 9.1.0
Date: Fri, 10 Jul 2026 00:36:44 +0000
Message-ID: <540153.c4930851642@nixpkgs.nixlore.dev>
In-Reply-To: <540153@nixpkgs.nixlore.dev>
References: <540153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540153#issuecomment-4930851642
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540153`
Commit: `b3bcb5472a04ead5c9345a3d1560d7bda23d6527`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python313Packages.gcal-sync
- python314Packages.gcal-sync
- tests.home-assistant-components.google

  :white_check_mark: 11 packages built:

- python313Packages.aioautomower
- python313Packages.ical
- python313Packages.pyrainbird
- python314Packages.aioautomower
- python314Packages.ical
- python314Packages.pyrainbird
- tests.home-assistant-components.husqvarna_automower
- tests.home-assistant-components.local_calendar
- tests.home-assistant-components.local_todo
- tests.home-assistant-components.rainbird
- tests.home-assistant-components.remote_calendar

---

python313Packages.gcal-sync
<pre>
/nix/store/ys5hvvkrg020x1xn1in1papyk9vjnx60-python3.13-pydantic-2.13.4/lib/python3.13/site-packages/pydantic/main.py:112: ValidationError
------------------------------ Captured log setup ------------------------------
DEBUG    asyncio:selector_events.py:64 Using selector: EpollSelector
------------------------------ Captured log call -------------------------------
DEBUG    gcal_sync.sync:sync.py:192 Performing full calendar sync for calendar some-calendar-id
DEBUG    gcal_sync.auth:auth.py:84 request[get]=/calendars/some-calendar-id/events {&#x27;maxResults&#x27;: 1000, &#x27;fields&#x27;: &#x27;kind,nextPageToken,nextSyncToken,items(id,iCalUID,summary,start,end,description,location,transparency,status,eventType,visibility,attendees,attendeesOmitted,recurrence,recurringEventId,originalStartTime,reminders)&#x27;}
INFO     aiohttp.access:web_log.py:229 127.0.0.1 [10/Jul/2026:00:36:18 +0000] &quot;GET /calendars/some-calendar-id/events?maxResults=1000&amp;fields=kind,nextPageToken,nextSyncToken,items(id,iCalUID,summary,start,end,description,location,transparency,status,eventType,visibility,attendees,attendeesOmitted,recurrence,recurringEventId,originalStartTime,reminders) HTTP/1.1&quot; 200 426 &quot;-&quot; &quot;Python/3.13 aiohttp/3.14.1&quot;
DEBUG    gcal_sync.auth:auth.py:106 response={&#x27;items&#x27;: [{&#x27;id&#x27;: &#x27;some-event-id-1&#x27;, &#x27;iCalUID&#x27;: &#x27;some-event-id-1@google.com&#x27;, &#x27;summary&#x27;: &#x27;Event 1&#x27;, &#x27;start&#x27;: {&#x27;date&#x27;: &#x27;2022-04-13&#x27;}, &#x27;end&#x27;: {&#x27;date&#x27;: &#x27;2022-04-14&#x27;}, &#x27;status&#x27;: &#x27;confirmed&#x27;, &#x27;recurrence&#x27;: [&#x27;RRULE:FREQ=WEEKLY;COUNT=5&#x27;]}], &#x27;nextSyncToken&#x27;: &#x27;sync-token-1&#x27;}
DEBUG    ical.types.data_types:data_types.py:124 Parsing field &#x27;rrule&#x27; with value &#x27;FREQ=WEEKLY;COUNT=5&#x27; as types [&lt;class &#x27;ical.types.recur.Recur&#x27;&gt;]
DEBUG    ical.types.data_types:data_types.py:168 Decoding &#x27;rrule&#x27; as type &#x27;&lt;class &#x27;ical.types.recur.Recur&#x27;&gt;&#x27;
DEBUG    gcal_sync.api:api.py:558 Created timeline of 1 events
DEBUG    ical.types.data_types:data_types.py:124 Parsing field &#x27;rrule&#x27; with value &#x27;FREQ=WEEKLY;COUNT=5&#x27; as types [&lt;class &#x27;ical.types.recur.Recur&#x27;&gt;]
DEBUG    ical.types.data_types:data_types.py:168 Decoding &#x27;rrule&#x27; as type &#x27;&lt;class &#x27;ical.types.recur.Recur&#x27;&gt;&#x27;
DEBUG    ical.types.data_types:data_types.py:124 Parsing field &#x27;rrule&#x27; with value &#x27;FREQ=WEEKLY;COUNT=5&#x27; as types [&lt;class &#x27;ical.types.recur.Recur&#x27;&gt;]
DEBUG    ical.types.data_types:data_types.py:168 Decoding &#x27;rrule&#x27; as type &#x27;&lt;class &#x27;ical.types.recur.Recur&#x27;&gt;&#x27;
=========================== short test summary info ============================
FAILED tests/test_api.py::test_delete_recurring_event_and_future[json-store] - pydantic_core._pydantic_core.ValidationError: 1 validation error for Recur
FAILED tests/test_api.py::test_delete_recurring_event_and_future[in-memory-store] - pydantic_core._pydantic_core.ValidationError: 1 validation error for Recur
======================== 2 failed, 183 passed in 1.13s =========================</pre>

python314Packages.gcal-sync
<pre>
/nix/store/l7jpgs2q7x7kbgz4f6wbdd9cjxsq3shx-python3.14-pydantic-2.13.4/lib/python3.14/site-packages/pydantic/main.py:112: ValidationError
------------------------------ Captured log setup ------------------------------
DEBUG    asyncio:selector_events.py:64 Using selector: EpollSelector
------------------------------ Captured log call -------------------------------
DEBUG    gcal_sync.sync:sync.py:192 Performing full calendar sync for calendar some-calendar-id
DEBUG    gcal_sync.auth:auth.py:84 request[get]=/calendars/some-calendar-id/events {&#x27;maxResults&#x27;: 1000, &#x27;fields&#x27;: &#x27;kind,nextPageToken,nextSyncToken,items(id,iCalUID,summary,start,end,description,location,transparency,status,eventType,visibility,attendees,attendeesOmitted,recurrence,recurringEventId,originalStartTime,reminders)&#x27;}
INFO     aiohttp.access:web_log.py:229 127.0.0.1 [10/Jul/2026:00:36:02 +0000] &quot;GET /calendars/some-calendar-id/events?maxResults=1000&amp;fields=kind,nextPageToken,nextSyncToken,items(id,iCalUID,summary,start,end,description,location,transparency,status,eventType,visibility,attendees,attendeesOmitted,recurrence,recurringEventId,originalStartTime,reminders) HTTP/1.1&quot; 200 426 &quot;-&quot; &quot;Python/3.14 aiohttp/3.14.1&quot;
DEBUG    gcal_sync.auth:auth.py:106 response={&#x27;items&#x27;: [{&#x27;id&#x27;: &#x27;some-event-id-1&#x27;, &#x27;iCalUID&#x27;: &#x27;some-event-id-1@google.com&#x27;, &#x27;summary&#x27;: &#x27;Event 1&#x27;, &#x27;start&#x27;: {&#x27;date&#x27;: &#x27;2022-04-13&#x27;}, &#x27;end&#x27;: {&#x27;date&#x27;: &#x27;2022-04-14&#x27;}, &#x27;status&#x27;: &#x27;confirmed&#x27;, &#x27;recurrence&#x27;: [&#x27;RRULE:FREQ=WEEKLY;COUNT=5&#x27;]}], &#x27;nextSyncToken&#x27;: &#x27;sync-token-1&#x27;}
DEBUG    ical.types.data_types:data_types.py:124 Parsing field &#x27;rrule&#x27; with value &#x27;FREQ=WEEKLY;COUNT=5&#x27; as types [&lt;class &#x27;ical.types.recur.Recur&#x27;&gt;]
DEBUG    ical.types.data_types:data_types.py:168 Decoding &#x27;rrule&#x27; as type &#x27;&lt;class &#x27;ical.types.recur.Recur&#x27;&gt;&#x27;
DEBUG    gcal_sync.api:api.py:558 Created timeline of 1 events
DEBUG    ical.types.data_types:data_types.py:124 Parsing field &#x27;rrule&#x27; with value &#x27;FREQ=WEEKLY;COUNT=5&#x27; as types [&lt;class &#x27;ical.types.recur.Recur&#x27;&gt;]
DEBUG    ical.types.data_types:data_types.py:168 Decoding &#x27;rrule&#x27; as type &#x27;&lt;class &#x27;ical.types.recur.Recur&#x27;&gt;&#x27;
DEBUG    ical.types.data_types:data_types.py:124 Parsing field &#x27;rrule&#x27; with value &#x27;FREQ=WEEKLY;COUNT=5&#x27; as types [&lt;class &#x27;ical.types.recur.Recur&#x27;&gt;]
DEBUG    ical.types.data_types:data_types.py:168 Decoding &#x27;rrule&#x27; as type &#x27;&lt;class &#x27;ical.types.recur.Recur&#x27;&gt;&#x27;
=========================== short test summary info ============================
FAILED tests/test_api.py::test_delete_recurring_event_and_future[json-store] - pydantic_core._pydantic_core.ValidationError: 1 validation error for Recur
FAILED tests/test_api.py::test_delete_recurring_event_and_future[in-memory-store] - pydantic_core._pydantic_core.ValidationError: 1 validation error for Recur
======================== 2 failed, 183 passed in 1.19s =========================</pre>
