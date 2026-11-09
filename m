From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.watchdog: 6.0.0 -> 7.0.0"
Date: Mon, 09 Nov 2026 17:17:20 +0000
Message-ID: <584717.c6746533999@nixpkgs.nixlore.dev>
In-Reply-To: <584717@nixpkgs.nixlore.dev>
References: <584717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584717#issuecomment-6746533999
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here you go

```
=================================== FAILURES ===================================
____________________ test_can_watch_for_changes_with_gevent ____________________

    def test_can_watch_for_changes_with_gevent():
        # Given a gevent-based thread that counts stuff and sleeps every second
        count = 0

        def counter():
            nonlocal count
            while True:
                count += 1
                time.sleep(1)

        counter_thread = Thread(target=counter, daemon=True)
        counter_thread.start()

        # And an event handler that gets notified when this file changes
        events = []

        class Handler(FileSystemEventHandler):
            def on_any_event(self, event):
                events.append(event)

        # And an observer that dispatches to that handler
        try:
            observer = Observer()
            observer.schedule(Handler(), rel(), recursive=True)
            observer.start()

            # When I touch this file
            subprocess.run(["touch", __file__])

            # And wait a second
            time.sleep(1)

            # Then the counter should have incremented
            assert count >= 2

            # And the event should have been observed
>           assert FileModifiedEvent(__file__) in events
E           AssertionError: assert FileModifiedEvent(src_path='/build/watchdog_gevent-0.2.1/tests/test_observer.py', dest_path='', event_type='modified', is_directory=False, is_synthetic=False) in [FileOpenedEvent(src_path='/build/watchdog_gevent-0.2.1/tests/test_observer.py', dest_path='', event_type='opened', is...path='/build/watchdog_gevent-0.2.1/tests', dest_path='', event_type='modified', is_directory=True, is_synthetic=False)]
E            +  where FileModifiedEvent(src_path='/build/watchdog_gevent-0.2.1/tests/test_observer.py', dest_path='', event_type='modified', is_directory=False, is_synthetic=False) = FileModifiedEvent('/build/watchdog_gevent-0.2.1/tests/test_observer.py')

tests/test_observer.py:53: AssertionError
=========================== short test summary info ============================
FAILED tests/test_observer.py::test_can_watch_for_changes_with_gevent - AssertionError: assert FileModifiedEvent(src_path='/build/watchdog_gevent-0...
```
