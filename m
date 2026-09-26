From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/grist: gVisor error when using grist
Date: Sat, 26 Sep 2026 13:28:53 +0000
Message-ID: <567132.c5846657193@nixpkgs.nixlore.dev>
In-Reply-To: <567132@nixpkgs.nixlore.dev>
References: <567132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567132#issuecomment-5846657193
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduced with `DEBUG=1`:

Grist Logs
`
Started Grist Core.
Welcome to Grist.
2026-09-26 13:23:27.687 - info: RestartShell: starting
2026-09-26 13:23:27.690 - info: RestartShell: listening on port 58979
2026-09-26 13:23:27.691 - info: RestartShell: spawning child
Welcome to Grist.
2026-09-26 13:23:28.305 - info: Setting up database...
2026-09-26 13:23:28.355 - info: Database setup complete.
2026-09-26 13:23:28.356 - info: == Grist version is 1.7.19 (commit unknown)
2026-09-26 13:23:28.358 - debug: skipping incomplete language ar (set GRIST_OFFER_ALL_LANGUAGES if you want it)
2026-09-26 13:23:28.358 - debug: skipping incomplete language bci (set GRIST_OFFER_ALL_LANGUAGES if you want it)
2026-09-26 13:23:28.360 - debug: skipping incomplete language ca (set GRIST_OFFER_ALL_LANGUAGES if you want it)
2026-09-26 13:23:28.367 - debug: skipping incomplete language en-GB (set GRIST_OFFER_ALL_LANGUAGES if you want it)
2026-09-26 13:23:28.370 - debug: skipping incomplete language fa (set GRIST_OFFER_ALL_LANGUAGES if you want it)
2026-09-26 13:23:28.375 - debug: skipping incomplete language ig (set GRIST_OFFER_ALL_LANGUAGES if you want it)
2026-09-26 13:23:28.379 - debug: skipping incomplete language nl (set GRIST_OFFER_ALL_LANGUAGES if you want it)
2026-09-26 13:23:28.390 - debug: skipping incomplete language th (set GRIST_OFFER_ALL_LANGUAGES if you want it)
2026-09-26 13:23:28.390 - debug: skipping incomplete language tr (set GRIST_OFFER_ALL_LANGUAGES if you want it)
2026-09-26 13:23:28.392 - debug: skipping incomplete language ur (set GRIST_OFFER_ALL_LANGUAGES if you want it)
2026-09-26 13:23:28.395 - debug: skipping incomplete language zun (set GRIST_OFFER_ALL_LANGUAGES if you want it)
2026-09-26 13:23:28.401 - warn: did not find an appropriately named example workspace in deployment
2026-09-26 13:23:28.402 - info: Creating local/dummy DocWorker
2026-09-26 13:23:28.403 - info: No plugins found in directory: /var/lib/grist-core/plugins
2026-09-26 13:23:28.403 - info: No plugins found in directory: /nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/plugins
2026-09-26 13:23:28.403 - info: Found 0 valid plugins on the system
┌────────────────────────────────────────┐
│                                        │
│   BOOT KEY: REDACTED   │
│                                        │
│   Use this key at /boot to sign in.    │
│                                        │
└────────────────────────────────────────┘
2026-09-26 13:23:28.413 - info: activity docCount=1, orgCount=0, orgInGoodStandingCount=0, userCount=6, userWithLoginCount=6
2026-09-26 13:23:28.417 - warn: Failed to create GoogleAuth endpoint: GOOGLE_CLIENT_SECRET is not defined
2026-09-26 13:23:28.417 - warn: OAuth2 clients require OAUTH2_GRIST_HOST or APP_HOME_URL to be set
2026-09-26 13:23:28.417 - info: Configured OAuth2 clients: []
2026-09-26 13:23:28.419 - info: Attachment store backend availability { available: [], unavailable: [ 'snapshots' ] }
2026-09-26 13:23:28.419 - warn: External attachment store 'snapshots' requested, but no snapshot storage is configured.
2026-09-26 13:23:28.419 - info: AttachmentStoreProvider initialised with stores:
2026-09-26 13:23:28.421 - info: Server timeouts: requestTimeout 306000 keepAliveTimeout 305000 headersTimeout 306000
2026-09-26 13:23:28.424 - info: pluginServer available at 127.0.0.1:45475
2026-09-26 13:23:28.424 - info: == appRoot: /nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core
2026-09-26 13:23:28.424 - info: == i18:namespace: client,server
2026-09-26 13:23:28.424 - info: == docsRoot: /var/lib/grist-core/docs
2026-09-26 13:23:28.424 - info: == defaultBaseDomain: undefined
2026-09-26 13:23:28.424 - info: == database: sqlite:///var/lib/grist-core/db.sqlite
2026-09-26 13:23:28.424 - info: == tag: unknown
2026-09-26 13:23:28.424 - info: == userRoot: /var/lib/grist-core
2026-09-26 13:23:28.424 - info: == instanceRoot: /var/lib/grist-core
2026-09-26 13:23:28.424 - info: == proxy: enabled
2026-09-26 13:23:28.424 - info: == loginMiddlewareComment: no-logins
2026-09-26 13:23:28.424 - info: == docWorkerId: babyshark_58979
2026-09-26 13:23:28.424 - info: == docWorkerInternalUrl: http://localhost:58979/
2026-09-26 13:23:28.424 - info: == docWorkerAddressSource: none
2026-09-26 13:23:28.424 - info: == pluginUrl: http://127.0.0.1:45475/
2026-09-26 13:23:28.424 - info: == willServePlugins: true
2026-09-26 13:23:28.425 - info: == grist.access.defaultEmail: you@example.com [GRIST_DEFAULT_EMAIL]
2026-09-26 13:23:28.425 - info: == grist.access.docAuthCacheTTL: 5000 [default]
2026-09-26 13:23:28.425 - info: == grist.access.listPublicSites: false [default]
2026-09-26 13:23:28.425 - info: == grist.access.supportEmail: support@getgrist.com [default]
2026-09-26 13:23:28.425 - info: == grist.assistant.apiKey: - [ASSISTANT_API_KEY]
2026-09-26 13:23:28.425 - info: == grist.attachmentStores.mode: snapshots [default]
2026-09-26 13:23:28.425 - info: == grist.attachmentStores.threshold: 50 [default]
2026-09-26 13:23:28.425 - info: == grist.boot.key: REDACTED [GRIST_BOOT_KEY]
2026-09-26 13:23:28.425 - info: == grist.client.broadcastTimeoutMs: 60000 [default]
2026-09-26 13:23:28.425 - info: == grist.db.postgres.usePreparedStatements: false [default]
2026-09-26 13:23:28.425 - info: == grist.docApi.maxParallelRequestsPerDoc: 10 [default]
2026-09-26 13:23:28.425 - info: == grist.docWorker.updateLoadIntervalMs: 5000 [default]
2026-09-26 13:23:28.425 - info: == grist.docWorker.updateLoadVarianceMs: 1000 [default]
2026-09-26 13:23:28.425 - info: == grist.externalStorage.active: false
2026-09-26 13:23:28.425 - info: == grist.externalStorage.activeDocTimeout: 5 [default]
2026-09-26 13:23:28.425 - info: == grist.externalStorage.minio.bucket: - [GRIST_DOCS_MINIO_BUCKET]
2026-09-26 13:23:28.425 - info: == grist.features.formFraming: border [default]
2026-09-26 13:23:28.425 - info: == grist.history.action.maxBytes: 1000000000 [default]
2026-09-26 13:23:28.425 - info: == grist.history.action.maxRows: 1000 [default]
2026-09-26 13:23:28.425 - info: == grist.integrations.sql.timeout: 1000 [default]
2026-09-26 13:23:28.425 - info: == grist.log.apiDetails: false [default] [GRIST_LOG_API_DETAILS]
2026-09-26 13:23:28.425 - info: == grist.log.json: false [default] [GRIST_LOG_AS_JSON]
2026-09-26 13:23:28.425 - info: == grist.login.active: minimal
2026-09-26 13:23:28.425 - info: == grist.login.forced: false [GRIST_FORCE_LOGIN]
2026-09-26 13:23:28.425 - info: == grist.login.type: boot-key [GRIST_LOGIN_SYSTEM_TYPE]
2026-09-26 13:23:28.425 - info: == grist.mcp.enabled: false [default]
2026-09-26 13:23:28.425 - info: == grist.orgs.canAnyoneCreateOrgs: false [GRIST_ORG_CREATION_ANYONE]
2026-09-26 13:23:28.425 - info: == grist.orgs.enablePersonalOrgs: true [GRIST_PERSONAL_ORGS]
2026-09-26 13:23:28.425 - info: == grist.proxy: - [GRIST_PROXY_FOR_UNTRUSTED_URLS]
2026-09-26 13:23:28.425 - info: == grist.server.headersTimeoutMs: 306000 [default]
2026-09-26 13:23:28.425 - info: == grist.server.keepAliveTimeoutMs: 305000 [default]
2026-09-26 13:23:28.425 - info: == grist.server.requestTimeoutMs: 306000 [default]
2026-09-26 13:23:28.425 - info: == grist.telemetry.syncWork.breakMs: 50 [default]
2026-09-26 13:23:28.425 - info: == grist.telemetry.syncWork.limitMs: 50 [default]
2026-09-26 13:23:28.425 - info: == grist.userPresence.enable: true [default]
2026-09-26 13:23:28.425 - info: == grist.userPresence.iconPerTab: false [default]
2026-09-26 13:23:28.425 - debug: FlexServer is ready
2026-09-26 13:23:28.425 - info: RestartShell: child ready
2026-09-26 13:23:32.116 - debug: Auth[GET]: localhost:58979 / customHostSession=, method=GET, host=localhost:58979, path=/, org=docs, email=anon@getgrist.com, userId=1, altSessionId=9U7V6KBBxstUUQyS7YAQeV
2026-09-26 13:23:32.315 - debug: Auth[GET]: localhost:58979 /session/access/active customHostSession=, method=GET, host=localhost:58979, path=/session/access/active, org=docs, email=anon@getgrist.com, userId=1, altSessionId=9U7V6KBBxstUUQyS7YAQeV
2026-09-26 13:23:32.327 - debug: Auth[GET]: localhost:58979 /session/access/all customHostSession=, method=GET, host=localhost:58979, path=/session/access/all, org=docs, email=anon@getgrist.com, userId=1, altSessionId=9U7V6KBBxstUUQyS7YAQeV
2026-09-26 13:23:32.363 - debug: Auth[GET]: localhost:58979 /orgs/0/workspaces customHostSession=, method=GET, host=localhost:58979, path=/orgs/0/workspaces, org=docs, email=anon@getgrist.com, userId=1, altSessionId=9U7V6KBBxstUUQyS7YAQeV
2026-09-26 13:23:34.385 - debug: Auth[GET]: localhost:58979 / customHostSession=, method=GET, host=localhost:58979, path=/, org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV
2026-09-26 13:23:34.567 - debug: Auth[GET]: localhost:58979 /session/access/active customHostSession=, method=GET, host=localhost:58979, path=/session/access/active, org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV
2026-09-26 13:23:34.578 - debug: Auth[GET]: localhost:58979 /session/access/all customHostSession=, method=GET, host=localhost:58979, path=/session/access/all, org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV
2026-09-26 13:23:34.644 - debug: Auth[GET]: localhost:58979 /orgs/0/workspaces customHostSession=, method=GET, host=localhost:58979, path=/orgs/0/workspaces, org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV
2026-09-26 13:23:34.662 - debug: Auth[GET]: localhost:58979 /orgs/0/usage customHostSession=, method=GET, host=localhost:58979, path=/orgs/0/usage, org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV
2026-09-26 13:23:39.404 - debug: Auth[GET]: localhost:58979 /1JRkE5szEN9F/Document-sans-titre customHostSession=, method=GET, host=localhost:58979, path=/1JRkE5szEN9F/Document-sans-titre, org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV
2026-09-26 13:23:39.608 - debug: Auth[GET]: localhost:58979 /session/access/active customHostSession=, method=GET, host=localhost:58979, path=/session/access/active, org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV
2026-09-26 13:23:39.614 - debug: Auth[GET]: localhost:58979 /session/access/all customHostSession=, method=GET, host=localhost:58979, path=/session/access/all, org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV
2026-09-26 13:23:39.634 - debug: allowHost:  req=http://localhost:58979/?clientId=0&counter=3&newClient=1&browserSettings=%7B%22timezone%22%3A%22Europe%2FParis%22%7D&user=&doc=1JRkE5szEN9FRsxyyeEBac, origin=http://localhost:58979, actualUrl=localhost, allowedUrl=localhost
2026-09-26 13:23:39.645 - info: Comm: Got Websocket connection clientId=b308253c3f03810c, counter=null, urlPath=/?clientId=0&counter=3&newClient=1&browserSettings=%7B%22timezone%22%3A%22Europe%2FParis%22%7D&user=&doc=1JRkE5szEN9FRsxyyeEBac, reuseClient=false
2026-09-26 13:23:39.646 - debug: Client sending clientConnect newClient=true, needReload=false, docsClosed=0, missedMessages=undefined, org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV, age=0, clientId=b308253c3f03810c, counter=3
2026-09-26 13:23:39.648 - debug: Auth[GET]: localhost:58979 /docs/1JRkE5szEN9F customHostSession=, method=GET, host=localhost:58979, path=/docs/1JRkE5szEN9F, org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV
2026-09-26 13:23:39.727 - debug: DocManager.fetchDoc 1JRkE5szEN9FRsxyyeEBac
2026-09-26 13:23:39.746 - debug: ActiveDoc loadDoc org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV, age=0, clientId=b308253c3f03810c, counter=3, access=owners, docId=1JRkE5szEN9FRsxyyeEBac
2026-09-26 13:23:39.755 - debug: DB 1JRkE5szEN9FRsxyyeEBac open successfully
2026-09-26 13:23:39.763 - debug: 3-pipe Sandbox started sandboxPid=20984, flavor=gvisor, command=undefined, entryPoint=(default), docId=1JRkE5szEN9FRsxyyeEBac
2026-09-26 13:23:39.768 - debug: DocClients now 1 clients; new client is b308253c3f03810c (fd 0) org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV, age=0, clientId=b308253c3f03810c, counter=3, access=owners, docId=1JRkE5szEN9FRsxyyeEBac
2026-09-26 13:23:39.768 - info: ActiveDoc will stay open org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV, age=0, clientId=b308253c3f03810c, counter=3, access=owners, docId=1JRkE5szEN9FRsxyyeEBac
2026-09-26 13:23:39.768 - info: ActiveDoc fetchMetaTables org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV, age=0, clientId=b308253c3f03810c, counter=3, access=owners, docId=1JRkE5szEN9FRsxyyeEBac
2026-09-26 13:23:39.771 - debug: Time taken in getRecentMinimalActionGroups: 0 ms
2026-09-26 13:23:39.771 - info: DocManager openDoc done startTs=1790429019713, start=2026-09-26T13:23:39.713Z, org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV, age=0, clientId=b308253c3f03810c, counter=3, docId=1JRkE5szEN9FRsxyyeEBac, mark_openDocAuth=13, mark_fetchDoc=55, mark_fetchOther=58, mark_getDocUsage=58, mark_end=58
2026-09-26 13:23:39.776 - debug: DocClients skip broadcastDocMessage because it is not allowed for this client org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV, age=0, clientId=b308253c3f03810c, counter=3, access=owners, docId=1JRkE5szEN9FRsxyyeEBac
2026-09-26 13:23:39.784 - debug: activeDocMethod org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV, age=0, clientId=b308253c3f03810c, counter=3, access=owners, docId=1JRkE5szEN9FRsxyyeEBac, docMethod=listActiveUserProfiles
2026-09-26 13:23:39.792 - debug: activeDocMethod org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV, age=0, clientId=b308253c3f03810c, counter=3, access=owners, docId=1JRkE5szEN9FRsxyyeEBac, docMethod=fetchTable
2026-09-26 13:23:39.793 - info: ActiveDoc fetchQuery {"tableId":"Table1","filters":{}} (regular) org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV, age=0, clientId=b308253c3f03810c, counter=3, access=owners, docId=1JRkE5szEN9FRsxyyeEBac
2026-09-26 13:23:39.794 - info: ActiveDoc fetchQuery -> 0 rows, cols: manualSort, A, B, C org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV, age=0, clientId=b308253c3f03810c, counter=3, access=owners, docId=1JRkE5szEN9FRsxyyeEBac
2026-09-26 13:23:39.800 - info: Sandbox stderr: run.py: sandbox/gvisor/run.py -E PYTHONPATH=/nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/sandbox/grist -E PIPE_MODE=minimal -m /nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/sandbox python3 -- /nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/sandbox/grist/main.py sandboxPid=20984, flavor=gvisor, command=undefined, entryPoint=(default), docId=1JRkE5szEN9FRsxyyeEBac
2026-09-26 13:23:39.809 - debug: activeDocMethod org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV, age=0, clientId=b308253c3f03810c, counter=3, access=owners, docId=1JRkE5szEN9FRsxyyeEBac, docMethod=getUsersForViewAs
2026-09-26 13:23:39.822 - info: Sandbox stderr: Error executing inside namespace: re-executing self: fork/exec /proc/self/exe: operation not permitted sandboxPid=20984, flavor=gvisor, command=undefined, entryPoint=(default), docId=1JRkE5szEN9FRsxyyeEBac
2026-09-26 13:23:39.826 - info: Sandbox stderr: Traceback (most recent call last):
  File "/nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/sandbox/gvisor/run.py", line 249, in <module>
    raise Exception('gvisor runsc problem: ' + json.dumps(command))
Exception: gvisor runsc problem: ["runsc", "-root", "/tmp/runsc", "-rootless", "-network", "none", "run", "_tmp_tmph1xutti_"] sandboxPid=20984, flavor=gvisor, command=undefined, entryPoint=(default), docId=1JRkE5szEN9FRsxyyeEBac
2026-09-26 13:23:39.833 - debug: NSandbox pyCall sandboxPid=20984, flavor=gvisor, command=undefined, entryPoint=(default), docId=1JRkE5szEN9FRsxyyeEBac, funcName=load_meta_tables, loadMs=69
2026-09-26 13:23:39.834 - warn: TableMetadataLoader opCorePush failed: Error: [Sandbox] [Sandbox] PipeFromSandbox is closed: Traceback (most recent call last):
  File "/nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/sandbox/gvisor/run.py", line 249, in <module>
    raise Exception('gvisor runsc problem: ' + json.dumps(command))
Exception: gvisor runsc problem: ["runsc", "-root", "/tmp/runsc", "-rootless", "-network", "none", "run", "_tmp_tmph1xutti_"]
2026-09-26 13:23:39.834 - debug: ActiveDoc loading 1 tables: Table1 org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV, age=0, clientId=b308253c3f03810c, counter=3, access=owners, docId=1JRkE5szEN9FRsxyyeEBac
2026-09-26 13:23:39.835 - warn: Sandbox unexpectedly exited with code 1 signal null sandboxPid=20984, flavor=gvisor, command=undefined, entryPoint=(default), docId=1JRkE5szEN9FRsxyyeEBac
2026-09-26 13:23:39.835 - warn: ActiveDoc _finishInitialization stopped with SandboxError: [Sandbox] PipeToSandbox is closed: Traceback (most recent call last):
  File "/nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/sandbox/gvisor/run.py", line 249, in <module>
    raise Exception('gvisor runsc problem: ' + json.dumps(command))
Exception: gvisor runsc problem: ["runsc", "-root", "/tmp/runsc", "-rootless", "-network", "none", "run", "_tmp_tmph1xutti_"]
    at NSandbox._sandboxClosedError (/nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/_build/app/server/lib/NSandbox.js:386:16)
    at NSandbox._sendData (/nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/_build/app/server/lib/NSandbox.js:334:24)
    at NSandbox.pyCall (/nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/_build/app/server/lib/NSandbox.js:173:14)
    at ActiveDoc._rawPyCall (/nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/_build/app/server/lib/ActiveDoc.js:2879:43) org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV, age=0, clientId=b308253c3f03810c, counter=3, access=owners, docId=1JRkE5szEN9FRsxyyeEBac
2026-09-26 13:23:39.835 - error: ActiveDoc ActiveDoc background initialization failed Error: ActiveDoc initialization failed: Error: [Sandbox] PipeToSandbox is closed: Traceback (most recent call last):
  File "/nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/sandbox/gvisor/run.py", line 249, in <module>
    raise Exception('gvisor runsc problem: ' + json.dumps(command))
Exception: gvisor runsc problem: ["runsc", "-root", "/tmp/runsc", "-rootless", "-network", "none", "run", "_tmp_tmph1xutti_"]
    at ActiveDoc._finishInitialization (/nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/_build/app/server/lib/ActiveDoc.js:2623:23) org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV, age=0, clientId=b308253c3f03810c, counter=3, access=owners, docId=1JRkE5szEN9FRsxyyeEBac
2026-09-26 13:23:39.836 - info: ActiveDoc finishInitialization done startTs=1790429019767, start=2026-09-26T13:23:39.767Z, org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV, age=0, clientId=b308253c3f03810c, counter=3, access=owners, docId=1JRkE5szEN9FRsxyyeEBac, mark_metadata=67, mark_end=69
2026-09-26 13:23:40.788 - debug: Subprocess control failure: Error: not found flavor=gvisor, command=undefined, entryPoint=(default), docId=1JRkE5szEN9FRsxyyeEBac
2026-09-26 13:23:42.872 - debug: activeDocMethod org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV, age=0, clientId=b308253c3f03810c, counter=3, access=owners, docId=1JRkE5szEN9FRsxyyeEBac, docMethod=applyUserActions
2026-09-26 13:23:42.878 - warn: Sharing Unable to apply action... SandboxError: [Sandbox] PipeToSandbox is closed: Traceback (most recent call last):
  File "/nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/sandbox/gvisor/run.py", line 249, in <module>
    raise Exception('gvisor runsc problem: ' + json.dumps(command))
Exception: gvisor runsc problem: ["runsc", "-root", "/tmp/runsc", "-rootless", "-network", "none", "run", "_tmp_tmph1xutti_"]
    at NSandbox._sandboxClosedError (/nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/_build/app/server/lib/NSandbox.js:386:16)
    at NSandbox._sendData (/nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/_build/app/server/lib/NSandbox.js:334:24)
    at NSandbox.pyCall (/nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/_build/app/server/lib/NSandbox.js:173:14)
    at ActiveDoc._rawPyCall (/nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/_build/app/server/lib/ActiveDoc.js:2879:43)
    at process.processTicksAndRejections (node:internal/process/task_queues:104:5)
    at async ActiveDoc.applyActionsToDataEngine (/nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/_build/app/server/lib/ActiveDoc.js:1762:35)
    at async Sharing._applyActionsToDataEngine (/nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/_build/app/server/lib/Sharing.js:190:29) org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV, age=0, clientId=b308253c3f03810c, counter=3, access=owners, docId=1JRkE5szEN9FRsxyyeEBac
2026-09-26 13:23:42.878 - info: ActiveDoc applyUserActions done startTs=1790429022872, start=2026-09-26T13:23:42.872Z, org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV, age=0, clientId=b308253c3f03810c, counter=3, access=owners, docId=1JRkE5szEN9FRsxyyeEBac, mark_waitForInit=6, actionDesc=[['AddRecord', 'Table1', null, {A: '1'}]], mark_accessRulesPreCheck=4, mark_end=6
2026-09-26 13:23:42.879 - warn: Client Responding to method applyUserActions with error: Error: [Sandbox] PipeToSandbox is closed: Traceback (most recent call last):
  File "/nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/sandbox/gvisor/run.py", line 249, in <module>
    raise Exception('gvisor runsc problem: ' + json.dumps(command))
Exception: gvisor runsc problem: ["runsc", "-root", "/tmp/runsc", "-rootless", "-network", "none", "run", "_tmp_tmph1xutti_"]
    at NSandbox._sandboxClosedError (/nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/_build/app/server/lib/NSandbox.js:386:16)
    at NSandbox._sendData (/nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/_build/app/server/lib/NSandbox.js:334:24)
    at NSandbox.pyCall (/nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/_build/app/server/lib/NSandbox.js:173:14)
    at ActiveDoc._rawPyCall (/nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/_build/app/server/lib/ActiveDoc.js:2879:43)
    at process.processTicksAndRejections (node:internal/process/task_queues:104:5)
    at async ActiveDoc.applyActionsToDataEngine (/nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/_build/app/server/lib/ActiveDoc.js:1762:35)
    at async Sharing._applyActionsToDataEngine (/nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/_build/app/server/lib/Sharing.js:190:29)  org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV, age=0, clientId=b308253c3f03810c, counter=3
2026-09-26 13:23:42.879 - warn: Client responding to #4 ERROR [Sandbox] PipeToSandbox is closed: Traceback (most recent call last):
  File "/nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/sandbox/gvisor/run.py", line 249, in <module>
    raise Exception('gvisor runsc problem: ' + json.dumps(command))
Exception: gvisor runsc problem: ["runsc", "-root", "/tmp/runsc", "-rootless", "-network", "none", "run", "_tmp_tmph1xutti_"]
 org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV, age=0, clientId=b308253c3f03810c, counter=3
2026-09-26 13:23:42.896 - debug: Auth[POST]: localhost:58979 /log customHostSession=, method=POST, host=localhost:58979, path=/log, org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV
2026-09-26 13:23:42.897 - debug: allowHost:  req=http://localhost:58979/log, origin=http://localhost:58979, actualUrl=localhost, allowedUrl=localhost
2026-09-26 13:23:42.908 - warn: client error fileName=http://localhost:58979/v/unknown/main.bundle.js, lineNumber=2, columnNumber=154154, message=[Sandbox] PipeToSandbox is closed: Traceback (most recent call last):
  File "/nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/sandbox/gvisor/run.py", line 249, in <module>
    raise Exception('gvisor runsc problem: ' + json.dumps(command))
Exception: gvisor runsc problem: ["runsc", "-root", "/tmp/runsc", "-rootless", "-network", "none", "run", "_tmp_tmph1xutti_"]
, docId=1JRkE5szEN9FRsxyyeEBac, page=http://localhost:58979/o/docs/1JRkE5szEN9F/Document-sans-titre, language=fr-FR, platform=Linux x86_64, userAgent=Mozilla/5.0 (X11; Linux x86_64; rv:156.0) Gecko/20100101 Firefox/156.0, org=docs, email=you@example.com, userId=5, altSessionId=9U7V6KBBxstUUQyS7YAQeV
`

Looking at the logs, the error seems to be related to the line `Error executing inside namespace: re-executing self: fork/exec /proc/self/exe: operation not permitted`
