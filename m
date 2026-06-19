From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: 1.30.2 -> 1.30.3; nginxMainline: 1.31.1 -> 1.31.2
Date: Fri, 19 Jun 2026 06:02:30 +0000
Message-ID: <533009.c4748921579@nixpkgs.nixlore.dev>
In-Reply-To: <533009@nixpkgs.nixlore.dev>
References: <533009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533009#issuecomment-4748921579
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All my failures are the result of `python313Packages.devpi-server` test failure:
```
=================================== FAILURES ===================================
__________ TestSubscriber.test_notifications_retried_after_exception ___________

self = <test_devpi_server.test_keyfs.TestSubscriber object at 0x7ffff410f230>
tmpdir = local('/build/pytest-of-nixbld/pytest-0/test_notifications_retried_aft0')
queue = <test_devpi_server.plugin._TimeoutQueue object at 0x7ffff3812580>
monkeypatch = <_pytest.monkeypatch.MonkeyPatch object at 0x7ffff3623d90>
storage = <class 'devpi_server.keyfs_sqlite_fs.Storage'>
storage_io_file_factory = <function get_io_file_factory.<locals>.io_file_factory at 0x7ffff31b18a0>

    def test_notifications_retried_after_exception(
        self, tmpdir, queue, monkeypatch, storage, storage_io_file_factory
    ):
        @contextlib.contextmanager
        def make_keyfs():
            keyfs = KeyFS(tmpdir, storage, io_file_factory=storage_io_file_factory)
            key1 = keyfs.add_key("NAME1", "hello", int)

            def subscriber(ev: KeyChangeEvent) -> None:
                queue.put(ev)

            keyfs.notifier.on_key_change(key1, subscriber)
            pool = ThreadPool()
            pool.register(keyfs.notifier)
            pool.start()
            try:
                yield key1
            finally:
                pool.kill()

        with make_keyfs() as key1, monkeypatch.context() as m:
            m.setattr(key1.keyfs._storage, "_notify_on_commit", lambda _x: 0 / 0)
            # we prevent the hooks from getting called
            with pytest.raises(ZeroDivisionError), key1.keyfs.write_transaction():
                key1.set(1)
            assert key1.keyfs.get_next_serial() == 1
>           assert key1.keyfs.notifier.read_event_serial() == -1
E           assert 0 == -1
E            +  where 0 = read_event_serial()
E            +    where read_event_serial = <devpi_server.keyfs.TxNotificationThread object at 0x7ffff35d6fd0>.read_event_serial
E            +      where <devpi_server.keyfs.TxNotificationThread object at 0x7ffff35d6fd0> = <KeyFS /build/pytest-of-nixbld/pytest-0/test_notifications_retried_aft0>.not
ifier
E            +        where <KeyFS /build/pytest-of-nixbld/pytest-0/test_notifications_retried_aft0> = <TypedKey NAME1 int hello>.keyfs

/build/source/server/test_devpi_server/test_keyfs.py:784: AssertionError

FAILED test_devpi_server/test_keyfs.py::TestSubscriber::test_notifications_retried_after_exception - assert 0 == -1
```
