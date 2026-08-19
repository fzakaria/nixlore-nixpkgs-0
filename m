From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mistral-vibe: test failure
Date: Wed, 19 Aug 2026 18:48:47 +0000
Message-ID: <554404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554404
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug
```
=========================== short test summary info ============================
FAILED tests/cli/test_ui_skill_dispatch.py::test_skill_without_args_does_not_add_extra_text - textual.worker.WorkerFailed: Worker raised exception: MountError("Can't mount widget(s) before ToolGroup(classes='tool-group') is mounted")
FAILED tests/core/test_worktree.py::test_separate_git_dir_uses_primary_worktree_root - git.exc.UnsafeOptionError: --separate-git-dir is not allowed, use `allow_unsafe_options=True` to allow it.
FAILED tests/core/test_worktree.py::test_separate_git_dir_linked_worktree_cannot_infer_primary_root - git.exc.UnsafeOptionError: --separate-git-dir is not allowed, use `allow_unsafe_options=True` to allow it.
===== 3 failed, 8492 passed, 15 skipped, 52 warnings in 139.44s (0:02:19) ======
```
### Steps to reproduce

With home manager: `programs.mistral-vibe.enable = true`

### Expected behaviour

`mistral-vibe` builds successfully

### Screenshots

_No response_

### Relevant log output
```console
=================================== FAILURES ===================================
_______________ test_skill_without_args_does_not_add_extra_text ________________
[gw4] linux -- Python 3.14.7 /nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14

vibe_app_with_skills = VibeApp(title='VibeApp', classes={'-dark-mode', '-theme-ansi-dark'}, pseudo_classes={'dark', 'ansi', 'focus'})

    @pytest.mark.asyncio
    async def test_skill_without_args_does_not_add_extra_text(
        vibe_app_with_skills: VibeApp,
    ) -> None:
>       async with vibe_app_with_skills.run_test() as pilot:
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

/build/source/tests/cli/test_ui_skill_dispatch.py:171:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/contextlib.py:221: in __aexit__
    await anext(self.gen)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = VibeApp(title='VibeApp', classes={'-dark-mode', '-theme-ansi-dark'}, pseudo_classes={'dark', 'ansi', 'focus'})
headless = True, size = (80, 24), tooltips = False, notifications = False
message_hook = None

    @asynccontextmanager
    async def run_test(
        self,
        *,
        headless: bool = True,
        size: tuple[int, int] | None = (80, 24),
        tooltips: bool = False,
        notifications: bool = False,
        message_hook: Callable[[Message], None] | None = None,
    ) -> AsyncGenerator[Pilot[ReturnType], None]:
        """An asynchronous context manager for testing apps.

        !!! tip

            See the guide for [testing](/guide/testing) Textual apps.

        Use this to run your app in "headless" mode (no output) and drive the app via a [Pilot][textual.pilot.Pilot] object.

        Example:

            
            async with app.run_test() as pilot:
                await pilot.click("#Button.ok")
                assert ...
            

        Args:
            headless: Run in headless mode (no output or input).
            size: Force terminal size to `(WIDTH, HEIGHT)`,
                or None to auto-detect.
            tooltips: Enable tooltips when testing.
            notifications: Enable notifications when testing.
            message_hook: An optional callback that will be called each time any message arrives at any
                message pump in the app.
        """
        from textual.pilot import Pilot

        app = self
        app._disable_tooltips = not tooltips
        app._disable_notifications = not notifications
        app_ready_event = asyncio.Event()

        def on_app_ready() -> None:
            """Called when app is ready to process events."""
            app_ready_event.set()

        async def run_app(app: App[ReturnType]) -> None:
            """Run the apps message loop.

            Args:
                app: App to run.
            """

            with app._context():
                try:
                    if message_hook is not None:
                        message_hook_context_var.set(message_hook)
                    app._loop = asyncio.get_running_loop()
                    app._thread_id = threading.get_ident()
                    await app._process_messages(
                        ready_callback=on_app_ready,
                        headless=headless,
                        terminal_size=size,
                    )
                finally:
                    app_ready_event.set()

        # Launch the app in the "background"

        self._task = app_task = create_task(run_app(app), name=f"run_test {app}")

        # Wait until the app has performed all startup routines.
        await app_ready_event.wait()
        with app._context():
            # Context manager returns pilot object to manipulate the app
            try:
                pilot = Pilot(app)
                await pilot._wait_for_screen()
                yield pilot
            finally:
                await asyncio.sleep(0)
                # Shutdown the app cleanly
                await app._shutdown()
                await app_task
                # Re-raise the exception which caused panic so test frameworks are aware
                if self._exception:
>                   raise self._exception
E                   textual.worker.WorkerFailed: Worker raised exception: MountError("Can't mount widget(s) before ToolGroup(classes='tool-group') is mounted")

/nix/store/jziy4nc5hgkgw4d8j6h9fw9f46a4iqia-python3.14-textual-8.2.8/lib/python3.14/site-packages/textual/app.py:2218: WorkerFailed
------------------------------ Captured log setup ------------------------------
DEBUG    vibe:scratchpad.py:21 Scratchpad initialized at /build/pytest-of-nixbld/pytest-0/popen-gw4/scratchpad257/vibe-scratchpad-c1eb8023-1
INFO     vibe:manager.py:44 Discovered 3 skill(s) from 1 search path(s)
----------------------------- Captured stderr call -----------------------------
╭───────────────────── Traceback (most recent call last) ──────────────────────╮
│ /nix/store/jziy4nc5hgkgw4d8j6h9fw9f46a4iqia-python3.14-textual-8.2.8/lib/pyt │
│ hon3.14/site-packages/textual/worker.py:370 in _run                          │
│                                                                              │
│   367 │   │   │   self.state = WorkerState.RUNNING                           │
│   368 │   │   │   app.log.worker(self)                                       │
│   369 │   │   │   try:                                                       │
│ ❱ 370 │   │   │   │   self._result = await self.run()                        │
│   371 │   │   │   except asyncio.CancelledError as error:                    │
│   372 │   │   │   │   self.state = WorkerState.CANCELLED                     │
│   373 │   │   │   │   self._error = error                                    │
│                                                                              │
│ ╭───────────────────────────────── locals ─────────────────────────────────╮ │
│ │           app = VibeApp(                                                 │ │
│ │                 │   title='VibeApp',                                     │ │
│ │                 │   classes={'-dark-mode', '-theme-ansi-dark'},          │ │
│ │                 │   pseudo_classes={'dark', 'ansi', 'focus'}             │ │
│ │                 )                                                        │ │
│ │         error = MountError("Can't mount widget(s) before                 │ │
│ │                 ToolGroup(classes='tool-group') is mounted")             │ │
│ │          self = <Worker                                                  │ │
│ │                 │   ERROR                                                │ │
│ │                 │   name='_listen_app_server_events'                     │ │
│ │                 │   description='<coroutine object                       │ │
│ │                 VibeApp._listen_app_server_events at 0x7fffd5d34c40>'    │ │
│ │                 >                                                        │ │
│ │ worker_failed = WorkerFailed('Worker raised exception:                   │ │
│ │                 MountError("Can\'t mount widget(s) before                │ │
│ │                 ToolGroup(classes=\'tool-group\') is mounted")')         │ │
│ ╰──────────────────────────────────────────────────────────────────────────╯ │
│                                                                              │
│ /nix/store/jziy4nc5hgkgw4d8j6h9fw9f46a4iqia-python3.14-textual-8.2.8/lib/pyt │
│ hon3.14/site-packages/textual/worker.py:354 in run                           │
│                                                                              │
│   351 │   │   Returns:                                                       │
│   352 │   │   │   Return value of the work.                                  │
│   353 │   │   """                                                            │
│ ❱ 354 │   │   return await (                                                 │
│   355 │   │   │   self._run_threaded() if self._thread_worker else self._run │
│   356 │   │   )                                                              │
│   357                                                                        │
│                                                                              │
│ ╭───────────────────────────────── locals ─────────────────────────────────╮ │
│ │ self = <Worker                                                           │ │
│ │        │   ERROR                                                         │ │
│ │        │   name='_listen_app_server_events'                              │ │
│ │        │   description='<coroutine object                                │ │
│ │        VibeApp._listen_app_server_events at 0x7fffd5d34c40>'             │ │
│ │        >                                                                 │ │
│ ╰──────────────────────────────────────────────────────────────────────────╯ │
│                                                                              │
│ /nix/store/jziy4nc5hgkgw4d8j6h9fw9f46a4iqia-python3.14-textual-8.2.8/lib/pyt │
│ hon3.14/site-packages/textual/worker.py:341 in _run_async                    │
│                                                                              │
│   338 │   │   ):                                                             │
│   339 │   │   │   return await self._work()                                  │
│   340 │   │   elif inspect.isawaitable(self._work):                          │
│ ❱ 341 │   │   │   return await self._work                                    │
│   342 │   │   elif callable(self._work):                                     │
│   343 │   │   │   raise WorkerError("Request to run a non-async function as  │
│   344 │   │   raise WorkerError("Unsupported attempt to run an async worker" │
│                                                                              │
│ ╭───────────────────────────────── locals ─────────────────────────────────╮ │
│ │ self = <Worker                                                           │ │
│ │        │   ERROR                                                         │ │
│ │        │   name='_listen_app_server_events'                              │ │
│ │        │   description='<coroutine object                                │ │
│ │        VibeApp._listen_app_server_events at 0x7fffd5d34c40>'             │ │
│ │        >                                                                 │ │
│ ╰──────────────────────────────────────────────────────────────────────────╯ │
│                                                                              │
│ /build/source/vibe/cli/textual_ui/app.py:1988 in _listen_app_server_events   │
│                                                                              │
│   1985 │   │   │   async for event in events:                                │
│   1986 │   │   │   │   if isinstance(event, TurnStarted):                    │
│   1987 │   │   │   │   │   await self._begin_unsolicited_turn()              │
│ ❱ 1988 │   │   │   │   await self._handle_turn_event(event)                  │
│   1989 │   │   │   │   if isinstance(event, TurnCompleted):                  │
│   1990 │   │   │   │   │   await self._complete_unsolicited_turn(event)      │
│   1991                                                                       │
│                                                                              │
│ ╭───────────────────────────────── locals ─────────────────────────────────╮ │
│ │  event = HistoryEntryAdded(                                              │ │
│ │          │   entry=PublicEffectEntry(                                    │ │
│ │          │   │   id='bf54b5d7-cbce-472b-b8da-d06bfee69f8c',              │ │
│ │          │   │   session_id='c1eb8023-7477-d976-1180-3b22ec8d9203',      │ │
│ │          │   │   turn_id='5ebf3b06-77bc-4a9a-85b7-b649b6f88bee',         │ │
│ │          │   │   created_at=1787164752873,                               │ │
│ │          │   │   updated_at=1787164752873,                               │ │
│ │          │   │                                                           │ │
│ │          generation_status=<PublicEntryGenerationStatus.IN_PROGRESS:     │ │
│ │          'in_progress'>,                                                 │ │
│ │          │   │   related_entry_id=None,                                  │ │
│ │          │   │   type='effect',                                          │ │
│ │          │   │   title='skill',                                          │ │
│ │          │   │   detail=SkillEffectDetail(                               │ │
│ │          │   │   │   tool_name='skill',                                  │ │
│ │          │   │   │   display=EffectCallDisplay(                          │ │
│ │          │   │   │   │   summary='Loading skill: my-skill',              │ │
│ │          │   │   │   │   content=None,                                   │ │
│ │          │   │   │   │   suffix='',                                      │ │
│ │          │   │   │   │   verb='Loading',                                 │ │
│ │          │   │   │   │   message='skill: my-skill',                      │ │
│ │          │   │   │   │   settled_verb='Loaded',                          │ │
│ │          │   │   │   │   settled_message='skill: my-skill',              │ │
│ │          │   │   │   │   status_text='Loading skill'                     │ │
│ │          │   │   │   ),                                                  │ │
│ │          │   │   │   kind=<ToolEffectKind.SKILL: 'skill'>,               │ │
│ │          │   │   │   input=SkillEffectInput(name='my-skill')             │ │
│ │          │   │   ),                                                      │ │
│ │          │   │   state=RunningEffectState(                               │ │
│ │          │   │   │   status='running',                                   │ │
│ │          │   │   │   output_text=''                                      │ │
│ │          │   │   )                                                       │ │
│ │          │   )                                                           │ │
│ │          )                                                               │ │
│ │ events = <async_generator object AppServerSession.events at              │ │
│ │          0x7fffd4959000>                                                 │ │
│ │   self = VibeApp(                                                        │ │
│ │          │   title='VibeApp',                                            │ │
│ │          │   classes={'-dark-mode', '-theme-ansi-dark'},                 │ │
│ │          │   pseudo_classes={'dark', 'ansi', 'focus'}                    │ │
│ │          )                                                               │ │
│ ╰──────────────────────────────────────────────────────────────────────────╯ │
│                                                                              │
│ /build/source/vibe/cli/textual_ui/app.py:1979 in _handle_turn_event          │
│                                                                              │
│   1976 │   │   elif self._loading_widget is None and is_progress_event(event │
│   1977 │   │   │   await self._ensure_loading_widget()                       │
│   1978 │   │   if self.event_handler:                                        │
│ ❱ 1979 │   │   │   await self.event_handler.handle_event(                    │
│   1980 │   │   │   │   event, loading_widget=self._loading_widget            │
│   1981 │   │   │   )                                                         │
│   1982                                                                       │
│                                                                              │
│ ╭───────────────────────────────── locals ─────────────────────────────────╮ │
│ │ entry = PublicEffectEntry(                                               │ │
│ │         │   id='bf54b5d7-cbce-472b-b8da-d06bfee69f8c',                   │ │
│ │         │   session_id='c1eb8023-7477-d976-1180-3b22ec8d9203',           │ │
│ │         │   turn_id='5ebf3b06-77bc-4a9a-85b7-b649b6f88bee',              │ │
│ │         │   created_at=1787164752873,                                    │ │
│ │         │   updated_at=1787164752873,                                    │ │
│ │         │   generation_status=<PublicEntryGenerationStatus.IN_PROGRESS:  │ │
│ │         'in_progress'>,                                                  │ │
│ │         │   related_entry_id=None,                                       │ │
│ │         │   type='effect',                                               │ │
│ │         │   title='skill',                                               │ │
│ │         │   detail=SkillEffectDetail(                                    │ │
│ │         │   │   tool_name='skill',                                       │ │
│ │         │   │   display=EffectCallDisplay(                               │ │
│ │         │   │   │   summary='Loading skill: my-skill',                   │ │
│ │         │   │   │   content=None,                                        │ │
│ │         │   │   │   suffix='',                                           │ │
│ │         │   │   │   verb='Loading',                                      │ │
│ │         │   │   │   message='skill: my-skill',                           │ │
│ │         │   │   │   settled_verb='Loaded',                               │ │
│ │         │   │   │   settled_message='skill: my-skill',                   │ │
│ │         │   │   │   status_text='Loading skill'                          │ │
│ │         │   │   ),                                                       │ │
│ │         │   │   kind=<ToolEffectKind.SKILL: 'skill'>,                    │ │
│ │         │   │   input=SkillEffectInput(name='my-skill')                  │ │
│ │         │   ),                                                           │ │
│ │         │   state=RunningEffectState(status='running', output_text='')   │ │
│ │         )                                                                │ │
│ │ event = HistoryEntryAdded(                                               │ │
│ │         │   entry=PublicEffectEntry(                                     │ │
│ │         │   │   id='bf54b5d7-cbce-472b-b8da-d06bfee69f8c',               │ │
│ │         │   │   session_id='c1eb8023-7477-d976-1180-3b22ec8d9203',       │ │
│ │         │   │   turn_id='5ebf3b06-77bc-4a9a-85b7-b649b6f88bee',          │ │
│ │         │   │   created_at=1787164752873,                                │ │
│ │         │   │   updated_at=1787164752873,                                │ │
│ │         │   │                                                            │ │
│ │         generation_status=<PublicEntryGenerationStatus.IN_PROGRESS:      │ │
│ │         'in_progress'>,                                                  │ │
│ │         │   │   related_entry_id=None,                                   │ │
│ │         │   │   type='effect',                                           │ │
│ │         │   │   title='skill',                                           │ │
│ │         │   │   detail=SkillEffectDetail(                                │ │
│ │         │   │   │   tool_name='skill',                                   │ │
│ │         │   │   │   display=EffectCallDisplay(                           │ │
│ │         │   │   │   │   summary='Loading skill: my-skill',               │ │
│ │         │   │   │   │   content=None,                                    │ │
│ │         │   │   │   │   suffix='',                                       │ │
│ │         │   │   │   │   verb='Loading',                                  │ │
│ │         │   │   │   │   message='skill: my-skill',                       │ │
│ │         │   │   │   │   settled_verb='Loaded',                           │ │
│ │         │   │   │   │   settled_message='skill: my-skill',               │ │
│ │         │   │   │   │   status_text='Loading skill'                      │ │
│ │         │   │   │   ),                                                   │ │
│ │         │   │   │   kind=<ToolEffectKind.SKILL: 'skill'>,                │ │
│ │         │   │   │   input=SkillEffectInput(name='my-skill')              │ │
│ │         │   │   ),                                                       │ │
│ │         │   │   state=RunningEffectState(                                │ │
│ │         │   │   │   status='running',                                    │ │
│ │         │   │   │   output_text=''                                       │ │
│ │         │   │   )                                                        │ │
│ │         │   )                                                            │ │
│ │         )                                                                │ │
│ │  self = VibeApp(                                                         │ │
│ │         │   title='VibeApp',                                             │ │
│ │         │   classes={'-dark-mode', '-theme-ansi-dark'},                  │ │
│ │         │   pseudo_classes={'dark', 'ansi', 'focus'}                     │ │
│ │         )                                                                │ │
│ ╰──────────────────────────────────────────────────────────────────────────╯ │
│                                                                              │
│ /build/source/vibe/cli/textual_ui/handlers/event_handler.py:134 in           │
│ handle_event                                                                 │
│                                                                              │
│   131 │   ) -> ToolCallMessage | None:                                       │
│   132 │   │   match event:                                                   │
│   133 │   │   │   case HistoryEntryAdded(entry=entry):                       │
│ ❱ 134 │   │   │   │   return await self._handle_entry_added(entry, loading_w │
│   135 │   │   │   case HistoryEntryUpdated() as update:                      │
│   136 │   │   │   │   await self._handle_entry_updated(update, loading_widge │
│   137 │   │   │   case TurnRetrying() if loading_widget is not None:         │
│                                                                              │
│ ╭───────────────────────────────── locals ─────────────────────────────────╮ │
│ │          entry = PublicEffectEntry(                                      │ │
│ │                  │   id='bf54b5d7-cbce-472b-b8da-d06bfee69f8c',          │ │
│ │                  │   session_id='c1eb8023-7477-d976-1180-3b22ec8d9203',  │ │
│ │                  │   turn_id='5ebf3b06-77bc-4a9a-85b7-b649b6f88bee',     │ │
│ │                  │   created_at=1787164752873,                           │ │
│ │                  │   updated_at=1787164752873,                           │ │
│ │                  │                                                       │ │
│ │                  generation_status=<PublicEntryGenerationStatus.IN_PROG… │ │
│ │                  'in_progress'>,                                         │ │
│ │                  │   related_entry_id=None,                              │ │
│ │                  │   type='effect',                                      │ │
│ │                  │   title='skill',                                      │ │
│ │                  │   detail=SkillEffectDetail(                           │ │
│ │                  │   │   tool_name='skill',                              │ │
│ │                  │   │   display=EffectCallDisplay(                      │ │
│ │                  │   │   │   summary='Loading skill: my-skill',          │ │
│ │                  │   │   │   content=None,                               │ │
│ │                  │   │   │   suffix='',                                  │ │
│ │                  │   │   │   verb='Loading',                             │ │
│ │                  │   │   │   message='skill: my-skill',                  │ │
│ │                  │   │   │   settled_verb='Loaded',                      │ │
│ │                  │   │   │   settled_message='skill: my-skill',          │ │
│ │                  │   │   │   status_text='Loading skill'                 │ │
│ │                  │   │   ),                                              │ │
│ │                  │   │   kind=<ToolEffectKind.SKILL: 'skill'>,           │ │
│ │                  │   │   input=SkillEffectInput(name='my-skill')         │ │
│ │                  │   ),                                                  │ │
│ │                  │   state=RunningEffectState(                           │ │
│ │                  │   │   status='running',                               │ │
│ │                  │   │   output_text=''                                  │ │
│ │                  │   )                                                   │ │
│ │                  )                                                       │ │
│ │          event = HistoryEntryAdded(                                      │ │
│ │                  │   entry=PublicEffectEntry(                            │ │
│ │                  │   │   id='bf54b5d7-cbce-472b-b8da-d06bfee69f8c',      │ │
│ │                  │   │                                                   │ │
│ │                  session_id='c1eb8023-7477-d976-1180-3b22ec8d9203',      │ │
│ │                  │   │   turn_id='5ebf3b06-77bc-4a9a-85b7-b649b6f88bee', │ │
│ │                  │   │   created_at=1787164752873,                       │ │
│ │                  │   │   updated_at=1787164752873,                       │ │
│ │                  │   │                                                   │ │
│ │                  generation_status=<PublicEntryGenerationStatus.IN_PROG… │ │
│ │                  'in_progress'>,                                         │ │
│ │                  │   │   related_entry_id=None,                          │ │
│ │                  │   │   type='effect',                                  │ │
│ │                  │   │   title='skill',                                  │ │
│ │                  │   │   detail=SkillEffectDetail(                       │ │
│ │                  │   │   │   tool_name='skill',                          │ │
│ │                  │   │   │   display=EffectCallDisplay(                  │ │
│ │                  │   │   │   │   summary='Loading skill: my-skill',      │ │
│ │                  │   │   │   │   content=None,                           │ │
│ │                  │   │   │   │   suffix='',                              │ │
│ │                  │   │   │   │   verb='Loading',                         │ │
│ │                  │   │   │   │   message='skill: my-skill',              │ │
│ │                  │   │   │   │   settled_verb='Loaded',                  │ │
│ │                  │   │   │   │   settled_message='skill: my-skill',      │ │
│ │                  │   │   │   │   status_text='Loading skill'             │ │
│ │                  │   │   │   ),                                          │ │
│ │                  │   │   │   kind=<ToolEffectKind.SKILL: 'skill'>,       │ │
│ │                  │   │   │   input=SkillEffectInput(name='my-skill')     │ │
│ │                  │   │   ),                                              │ │
│ │                  │   │   state=RunningEffectState(                       │ │
│ │                  │   │   │   status='running',                           │ │
│ │                  │   │   │   output_text=''                              │ │
│ │                  │   │   )                                               │ │
│ │                  │   )                                                   │ │
│ │                  )                                                       │ │
│ │ loading_widget = LoadingWidget(classes='loading-widget')                 │ │
│ │           self = <vibe.cli.textual_ui.handlers.event_handler.EventHandl… │ │
│ │                  object at 0x7fffd4ac2b30>                               │ │
│ ╰──────────────────────────────────────────────────────────────────────────╯ │
│                                                                              │
│ /build/source/vibe/cli/textual_ui/handlers/event_handler.py:167 in           │
│ _handle_entry_added                                                          │
│                                                                              │
│   164 │   │   │   case PublicEffectEntry():                                  │
│   165 │   │   │   │   await self._resolve_retry_presentation(continue_assist │
│   166 │   │   │   │   await self.finalize_streaming()                        │
│ ❱ 167 │   │   │   │   tool_call = await self._handle_effect_started(entry, l │
│   168 │   │   │   │   if _effect_is_terminal(entry):                         │
│   169 │   │   │   │   │   await self._handle_effect_completed(entry, loading │
│   170 │   │   │   │   return tool_call                                       │
│                                                                              │
│ ╭───────────────────────────────── locals ─────────────────────────────────╮ │
│ │          entry = PublicEffectEntry(                                      │ │
│ │                  │   id='bf54b5d7-cbce-472b-b8da-d06bfee69f8c',          │ │
│ │                  │   session_id='c1eb8023-7477-d976-1180-3b22ec8d9203',  │ │
│ │                  │   turn_id='5ebf3b06-77bc-4a9a-85b7-b649b6f88bee',     │ │
│ │                  │   created_at=1787164752873,                           │ │
│ │                  │   updated_at=1787164752873,                           │ │
│ │                  │                                                       │ │
│ │                  generation_status=<PublicEntryGenerationStatus.IN_PROG… │ │
│ │                  'in_progress'>,                                         │ │
│ │                  │   related_entry_id=None,                              │ │
│ │                  │   type='effect',                                      │ │
│ │                  │   title='skill',                                      │ │
│ │                  │   detail=SkillEffectDetail(                           │ │
│ │                  │   │   tool_name='skill',                              │ │
│ │                  │   │   display=EffectCallDisplay(                      │ │
│ │                  │   │   │   summary='Loading skill: my-skill',          │ │
│ │                  │   │   │   content=None,                               │ │
│ │                  │   │   │   suffix='',                                  │ │
│ │                  │   │   │   verb='Loading',                             │ │
│ │                  │   │   │   message='skill: my-skill',                  │ │
│ │                  │   │   │   settled_verb='Loaded',                      │ │
│ │                  │   │   │   settled_message='skill: my-skill',          │ │
│ │                  │   │   │   status_text='Loading skill'                 │ │
│ │                  │   │   ),                                              │ │
│ │                  │   │   kind=<ToolEffectKind.SKILL: 'skill'>,           │ │
│ │                  │   │   input=SkillEffectInput(name='my-skill')         │ │
│ │                  │   ),                                                  │ │
│ │                  │   state=RunningEffectState(                           │ │
│ │                  │   │   status='running',                               │ │
│ │                  │   │   output_text=''                                  │ │
│ │                  │   )                                                   │ │
│ │                  )                                                       │ │
│ │ loading_widget = LoadingWidget(classes='loading-widget')                 │ │
│ │           self = <vibe.cli.textual_ui.handlers.event_handler.EventHandl… │ │
│ │                  object at 0x7fffd4ac2b30>                               │ │
│ ╰──────────────────────────────────────────────────────────────────────────╯ │
│                                                                              │
│ /build/source/vibe/cli/textual_ui/handlers/event_handler.py:239 in           │
│ _handle_effect_started                                                       │
│                                                                              │
│   236 │   │   │   │   await self.mount_callback(tool_call)                   │
│   237 │   │   │   else:                                                      │
│   238 │   │   │   │   group = await self._ensure_tool_group()                │
│ ❱ 239 │   │   │   │   await self._mount_in_group(group, tool_call)           │
│   240 │   │   if loading_widget is not None:                                 │
│   241 │   │   │   loading_widget.set_status(entry.detail.display.status_text │
│   242 │   │   return tool_call                                               │
│                                                                              │
│ ╭───────────────────────────────── locals ─────────────────────────────────╮ │
│ │          entry = PublicEffectEntry(                                      │ │
│ │                  │   id='bf54b5d7-cbce-472b-b8da-d06bfee69f8c',          │ │
│ │                  │   session_id='c1eb8023-7477-d976-1180-3b22ec8d9203',  │ │
│ │                  │   turn_id='5ebf3b06-77bc-4a9a-85b7-b649b6f88bee',     │ │
│ │                  │   created_at=1787164752873,                           │ │
│ │                  │   updated_at=1787164752873,                           │ │
│ │                  │                                                       │ │
│ │                  generation_status=<PublicEntryGenerationStatus.IN_PROG… │ │
│ │                  'in_progress'>,                                         │ │
│ │                  │   related_entry_id=None,                              │ │
│ │                  │   type='effect',                                      │ │
│ │                  │   title='skill',                                      │ │
│ │                  │   detail=SkillEffectDetail(                           │ │
│ │                  │   │   tool_name='skill',                              │ │
│ │                  │   │   display=EffectCallDisplay(                      │ │
│ │                  │   │   │   summary='Loading skill: my-skill',          │ │
│ │                  │   │   │   content=None,                               │ │
│ │                  │   │   │   suffix='',                                  │ │
│ │                  │   │   │   verb='Loading',                             │ │
│ │                  │   │   │   message='skill: my-skill',                  │ │
│ │                  │   │   │   settled_verb='Loaded',                      │ │
│ │                  │   │   │   settled_message='skill: my-skill',          │ │
│ │                  │   │   │   status_text='Loading skill'                 │ │
│ │                  │   │   ),                                              │ │
│ │                  │   │   kind=<ToolEffectKind.SKILL: 'skill'>,           │ │
│ │                  │   │   input=SkillEffectInput(name='my-skill')         │ │
│ │                  │   ),                                                  │ │
│ │                  │   state=RunningEffectState(                           │ │
│ │                  │   │   status='running',                               │ │
│ │                  │   │   output_text=''                                  │ │
│ │                  │   )                                                   │ │
│ │                  )                                                       │ │
│ │       existing = None                                                    │ │
│ │          group = ToolGroup(classes='tool-group')                         │ │
│ │ loading_widget = LoadingWidget(classes='loading-widget')                 │ │
│ │           self = <vibe.cli.textual_ui.handlers.event_handler.EventHandl… │ │
│ │                  object at 0x7fffd4ac2b30>                               │ │
│ │      tool_call = ToolCallMessage(classes='tool-call')                    │ │
│ ╰──────────────────────────────────────────────────────────────────────────╯ │
│                                                                              │
│ /build/source/vibe/cli/textual_ui/handlers/event_handler.py:427 in           │
│ _mount_in_group                                                              │
│                                                                              │
│   424 │   │   if children:                                                   │
│   425 │   │   │   await self.mount_callback(widget, after=children[-1])      │
│   426 │   │   else:                                                          │
│ ❱ 427 │   │   │   await self.mount_callback(widget, container=group.content_ │
│   428 │   │   group.sync_visibility()                                        │
│   429 │                                                                      │
│   430 │   async def _handle_compact_start(self) -> None:                     │
│                                                                              │
│ ╭───────────────────────────────── locals ─────────────────────────────────╮ │
│ │ children = []                                                            │ │
│ │    group = ToolGroup(classes='tool-group')                               │ │
│ │     self = <vibe.cli.textual_ui.handlers.event_handler.EventHandler      │ │
│ │            object at 0x7fffd4ac2b30>                                     │ │
│ │   widget = ToolCallMessage(classes='tool-call')                          │ │
│ ╰──────────────────────────────────────────────────────────────────────────╯ │
│                                                                              │
│ /build/source/vibe/cli/textual_ui/app.py:4186 in _mount_and_scroll           │
│                                                                              │
│   4183 │   │   │   elif isinstance(after_parent, Widget):                    │
│   4184 │   │   │   │   await after_parent.mount(widget, after=after)         │
│   4185 │   │   │   elif container is not None:                               │
│ ❱ 4186 │   │   │   │   await container.mount(widget)                         │
│   4187 │   │   │   elif pin_anchor is not None:                              │
│   4188 │   │   │   │   await messages_area.mount(widget, before=pin_anchor)  │
│   4189 │   │   │   else:                                                     │
│                                                                              │
│ ╭────────────────────────────── locals ───────────────────────────────╮      │
│ │             after = None                                            │      │
│ │      after_parent = None                                            │      │
│ │            before = None                                            │      │
│ │     before_parent = None                                            │      │
│ │         container = ToolGroup(classes='tool-group')                 │      │
│ │ is_user_initiated = False                                           │      │
│ │     messages_area = VerticalGroup(id='messages')                    │      │
│ │        pin_anchor = None                                            │      │
│ │              self = VibeApp(                                        │      │
│ │                     │   title='VibeApp',                            │      │
│ │                     │   classes={                                   │      │
│ │                     │   │   '-dark-mode',                           │      │
│ │                     │   │   '-theme-ansi-dark'                      │      │
│ │                     │   },                                          │      │
│ │                     │   pseudo_classes={'dark', 'ansi', 'focus'}    │      │
│ │                     )                                               │      │
│ │     should_anchor = True                                            │      │
│ │            widget = ToolCallMessage(classes='tool-call')            │      │
│ ╰─────────────────────────────────────────────────────────────────────╯      │
│                                                                              │
│ /nix/store/jziy4nc5hgkgw4d8j6h9fw9f46a4iqia-python3.14-textual-8.2.8/lib/pyt │
│ hon3.14/site-packages/textual/widget.py:1454 in mount                        │
│                                                                              │
│   1451 │   │   if self._closing or self._pruning:                            │
│   1452 │   │   │   return AwaitMount(self, [])                               │
│   1453 │   │   if not self.is_attached:                                      │
│ ❱ 1454 │   │   │   raise MountError(f"Can't mount widget(s) before {self!r}  │
│   1455 │   │   # Check for duplicate IDs in the incoming widgets             │
│   1456 │   │   ids_to_mount = [                                              │
│   1457 │   │   │   widget_id for widget in widgets if (widget_id := widget.i │
│                                                                              │
│ ╭───────────────────── locals ──────────────────────╮                        │
│ │   after = None                                    │                        │
│ │  before = None                                    │                        │
│ │    self = ToolGroup(classes='tool-group')         │                        │
│ │ widgets = (ToolCallMessage(classes='tool-call'),) │                        │
│ ╰───────────────────────────────────────────────────╯                        │
╰──────────────────────────────────────────────────────────────────────────────╯
MountError: Can't mount widget(s) before ToolGroup(classes='tool-group') is
mounted
------------------------------ Captured log call -------------------------------
DEBUG    vibe:admin_config.py:81 Managed config fetch failed url=https://chat.mistral.ai/api/v1/code/managed-config error=[Errno -3] Temporary failure in name resolution
WARNING  vibe:_resources.py:637 Admin-managed config not applied outcome=fetch_failed error=[Errno -3] Temporary failure in name resolution
_______________ test_separate_git_dir_uses_primary_worktree_root _______________
[gw2] linux -- Python 3.14.7 /nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14

tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/popen-gw2/test_separate_git_dir_uses_pri0')

    def test_separate_git_dir_uses_primary_worktree_root(tmp_path: Path) -> None:
        repo_root = tmp_path / "repo"
        git_dir = tmp_path / "git-data"
>       _init_repo(repo_root, separate_git_dir=git_dir)

/build/source/tests/core/test_worktree.py:271:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/build/source/tests/core/test_worktree.py:23: in _init_repo
    repo = Repo.init(root, initial_branch="main", separate_git_dir=separate_git_dir)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/y471hqir066y911a3hk3qpm1gl4vrij9-python3.14-gitpython-3.1.58/lib/python3.14/site-packages/git/repo/base.py:1446: in init
    Git.check_unsafe_options(
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

cls = <class 'git.cmd.Git'>
options = ['--initial-branch', '--separate-git-dir']
unsafe_options = ['--template', '--separate-git-dir']

    @classmethod
    def check_unsafe_options(cls, options: List[str], unsafe_options: List[str]) -> None:
        """Raise :class:`~git.exc.UnsafeOptionError` for blocked option spellings.

        In addition to exact matches, this rejects abbreviated long options accepted
        by Git (for example, ``--upl`` for ``--upload-pack``) and unsafe short options
        whose values are joined to the same token, including after clusterable flags
        (for example, ``-uVALUE`` and ``-fuVALUE``).

        A list containing only bare names is treated as normalized keyword arguments,
        so multi-character names such as ``upload_p`` are checked as long-option
        abbreviations. If any item starts with ``-``, the list is treated as tokenized
        command-line input: bare items can be option values and are not checked as
        abbreviations. Thus ``["--origin", "upload"]`` is allowed. Single-dash options
        use short-option parsing rather than broad prefix matching, preserving safe
        attached values such as ``-oupstream`` and ``-bcurrent``.

        Some options passed to ``git <command>`` can execute arbitrary commands and
        are therefore blocked by default unless the caller explicitly allows them.
        """
        # Options can be of the form `foo`, `--foo`, `--foo bar`, or `--foo=bar`.
        # Git accepts any unambiguous prefix of a long option, so an abbreviated
        # spelling such as `--upl` for `--upload-pack` must be rejected too. An
        # option is unsafe if its canonical name is a prefix of any blocked
        # option's canonical name. Only long options and multi-character kwargs
        # can be abbreviations; single-character short options remain exact-match
        # only.
        canonical_unsafe_options = {cls._canonicalize_option_name(option): option for option in unsafe_options}
        unsafe_short_options = {
            canonical: option
            for canonical, option in canonical_unsafe_options.items()
            if option.startswith("-") and not option.startswith("--") and len(canonical) == 1
        }
        # These value-less Git flags can be clustered before another short option
        # (for example, ``-fuVALUE``). Stop at any other character because it may
        # begin an attached value, as ``o`` does in the safe option ``-oupstream``.
        clusterable_short_options = frozenset("46flnqsv")
        options_are_kwargs = all(not option.startswith("-") for option in options)
        for option in options:
            candidate = cls._canonicalize_option_name(option)
            if not candidate:
                continue
            unsafe_option = canonical_unsafe_options.get(candidate)
            if unsafe_option is not None:
>               raise UnsafeOptionError(f"{unsafe_option} is not allowed, use `allow_unsafe_options=True` to allow it.")
E               git.exc.UnsafeOptionError: --separate-git-dir is not allowed, use `allow_unsafe_options=True` to allow it.

/nix/store/y471hqir066y911a3hk3qpm1gl4vrij9-python3.14-gitpython-3.1.58/lib/python3.14/site-packages/git/cmd.py:1022: UnsafeOptionError
_______ test_separate_git_dir_linked_worktree_cannot_infer_primary_root ________
[gw7] linux -- Python 3.14.7 /nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14

tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/popen-gw7/test_separate_git_dir_linked_w0')

    def test_separate_git_dir_linked_worktree_cannot_infer_primary_root(
        tmp_path: Path,
    ) -> None:
        repo_root = tmp_path / "repo"
        git_dir = tmp_path / "git-data"
>       _init_repo(repo_root, separate_git_dir=git_dir)

/build/source/tests/core/test_worktree.py:292:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/build/source/tests/core/test_worktree.py:23: in _init_repo
    repo = Repo.init(root, initial_branch="main", separate_git_dir=separate_git_dir)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/y471hqir066y911a3hk3qpm1gl4vrij9-python3.14-gitpython-3.1.58/lib/python3.14/site-packages/git/repo/base.py:1446: in init
    Git.check_unsafe_options(
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

cls = <class 'git.cmd.Git'>
options = ['--initial-branch', '--separate-git-dir']
unsafe_options = ['--template', '--separate-git-dir']

    @classmethod
    def check_unsafe_options(cls, options: List[str], unsafe_options: List[str]) -> None:
        """Raise :class:`~git.exc.UnsafeOptionError` for blocked option spellings.

        In addition to exact matches, this rejects abbreviated long options accepted
        by Git (for example, ``--upl`` for ``--upload-pack``) and unsafe short options
        whose values are joined to the same token, including after clusterable flags
        (for example, ``-uVALUE`` and ``-fuVALUE``).

        A list containing only bare names is treated as normalized keyword arguments,
        so multi-character names such as ``upload_p`` are checked as long-option
        abbreviations. If any item starts with ``-``, the list is treated as tokenized
        command-line input: bare items can be option values and are not checked as
        abbreviations. Thus ``["--origin", "upload"]`` is allowed. Single-dash options
        use short-option parsing rather than broad prefix matching, preserving safe
        attached values such as ``-oupstream`` and ``-bcurrent``.

        Some options passed to ``git <command>`` can execute arbitrary commands and
        are therefore blocked by default unless the caller explicitly allows them.
        """
        # Options can be of the form `foo`, `--foo`, `--foo bar`, or `--foo=bar`.
        # Git accepts any unambiguous prefix of a long option, so an abbreviated
        # spelling such as `--upl` for `--upload-pack` must be rejected too. An
        # option is unsafe if its canonical name is a prefix of any blocked
        # option's canonical name. Only long options and multi-character kwargs
        # can be abbreviations; single-character short options remain exact-match
        # only.
        canonical_unsafe_options = {cls._canonicalize_option_name(option): option for option in unsafe_options}
        unsafe_short_options = {
            canonical: option
            for canonical, option in canonical_unsafe_options.items()
            if option.startswith("-") and not option.startswith("--") and len(canonical) == 1
        }
        # These value-less Git flags can be clustered before another short option
        # (for example, ``-fuVALUE``). Stop at any other character because it may
        # begin an attached value, as ``o`` does in the safe option ``-oupstream``.
        clusterable_short_options = frozenset("46flnqsv")
        options_are_kwargs = all(not option.startswith("-") for option in options)
        for option in options:
            candidate = cls._canonicalize_option_name(option)
            if not candidate:
                continue
            unsafe_option = canonical_unsafe_options.get(candidate)
            if unsafe_option is not None:
>               raise UnsafeOptionError(f"{unsafe_option} is not allowed, use `allow_unsafe_options=True` to allow it.")
E               git.exc.UnsafeOptionError: --separate-git-dir is not allowed, use `allow_unsafe_options=True` to allow it.

/nix/store/y471hqir066y911a3hk3qpm1gl4vrij9-python3.14-gitpython-3.1.58/lib/python3.14/site-packages/git/cmd.py:1022: UnsafeOptionError
=============================== warnings summary ===============================
../../nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464
../../nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464
../../nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464
../../nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464
../../nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464
../../nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464
../../nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464
../../nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464
../../nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464
  /nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: timeout

    self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")

../../nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124
../../nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124
../../nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124
../../nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124
../../nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124
../../nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124
../../nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124
../../nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124
  /nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124: PytestRemovedIn10Warning: Passing a non-Collection iterable to parametrize is deprecated.
  Test: tests/cli/textual_ui/test_chat_input_keybindings.py::test_option_left_and_option_right_move_by_word, argvalues type: zip
  Please convert to a list or tuple.
  See https://docs.pytest.org/en/stable/deprecations.html#parametrize-iterators
    metafunc.parametrize(*marker.args, **marker.kwargs, _param_mark=marker)

tests/tools/test_windows_shell.py:1603
tests/tools/test_windows_shell.py:1603
tests/tools/test_windows_shell.py:1603
tests/tools/test_windows_shell.py:1603
tests/tools/test_windows_shell.py:1603
tests/tools/test_windows_shell.py:1603
tests/tools/test_windows_shell.py:1603
tests/tools/test_windows_shell.py:1603
  /build/source/tests/tools/test_windows_shell.py:1603: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(20)

tests/autocompletion/test_ui_chat_autocompletion.py: 1 warning
tests/cli/test_copy_command.py: 2 warnings
tests/cli/test_log_command.py: 1 warning
tests/cli/test_rename_command.py: 4 warnings
tests/cli/test_ui_exit_command.py: 5 warnings
tests/cli/test_ui_teleport_availability.py: 4 warnings
tests/cli/test_whoami_command.py: 5 warnings
tests/cli/textual_ui/test_app_server_requests.py: 3 warnings
  /build/source/vibe/cli/textual_ui/app.py:1654: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
    if asyncio.iscoroutinefunction(handler):

tests/cli/test_connector_auth_app.py::TestWorkerStateChanged::test_connector_refresh_worker_with_tools_posts_closed
  /nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/unittest/mock.py:806: RuntimeWarning: coroutine 'ConnectorAuthApp._refresh_connector' was never awaited
    def __setattr__(self, name, value):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/cli/test_mcp_command.py::test_mcp_add_persists_canonical_mistral_config
  <frozen abc>:123: RuntimeWarning: coroutine 'MCPApp._run_refresh' was never awaited
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
14.31s call     tests/core/test_history_properties.py::test_manual_edits_during_review_stay_projectable
8.94s call     tests/onboarding/test_ui_onboarding.py::test_ui_switches_to_manual_path_while_browser_sign_in_is_running
7.34s call     tests/onboarding/test_ui_onboarding.py::test_ui_can_pick_a_theme_and_saves_selection
6.95s call     tests/onboarding/test_ui_onboarding.py::test_ui_allows_manual_path_when_browser_sign_in_is_supported
6.38s call     tests/onboarding/test_ui_onboarding.py::test_ui_browser_sign_in_falls_back_to_mistral_env_var_when_missing
6.18s call     tests/onboarding/test_ui_onboarding.py::test_ui_keeps_manual_flow_when_browser_sign_in_is_unsupported
5.95s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_does_not_trigger_completion_when_navigating_history
5.79s call     tests/onboarding/test_ui_onboarding.py::test_ui_custom_domain_input_resets_when_reentered
5.74s call     tests/onboarding/test_ui_onboarding.py::test_ui_custom_domain_submit_derives_api_base_from_domain
5.34s call     tests/cli/test_ui_session_incremental_renderer.py::test_ui_session_incremental_loader_pages_before_initial_snapshot[vibe_config_schema]
=========================== short test summary info ============================
FAILED tests/cli/test_ui_skill_dispatch.py::test_skill_without_args_does_not_add_extra_text - textual.worker.WorkerFailed: Worker raised exception: MountError("Can't mount widget(s) before ToolGroup(classes='tool-group') is mounted")
FAILED tests/core/test_worktree.py::test_separate_git_dir_uses_primary_worktree_root - git.exc.UnsafeOptionError: --separate-git-dir is not allowed, use `allow_unsafe_options=True` to allow it.
FAILED tests/core/test_worktree.py::test_separate_git_dir_linked_worktree_cannot_infer_primary_root - git.exc.UnsafeOptionError: --separate-git-dir is not allowed, use `allow_unsafe_options=True` to allow it.
===== 3 failed, 8492 passed, 15 skipped, 52 warnings in 139.44s (0:02:19) ======
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.6-201.fc44.x86_64, Fedora Linux, 44 (KDE Plasma Desktop Edition), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `not found`

### Notify maintainers

@GaetanLepage @shikanime @mana-byte

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/554404
