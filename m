From: "dbalan" <dbalan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zitadel: 2.71.7 -> 4.20.3, zitadel-login: init at 4.20.3, protoc-gen-js: 3.21.4 -> 4.0.2
Date: Tue, 03 Nov 2026 20:17:04 +0000
Message-ID: <561044.c6614448070@nixpkgs.nixlore.dev>
In-Reply-To: <561044@nixpkgs.nixlore.dev>
References: <561044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561044#issuecomment-6614448070
X-GitHub-Login: dbalan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  @dbalan, what exactly failed for you? If it is something other than the forced re-login or the CockroachDB removal, I'd like to know so it can be documented.
> 
@byteflavour I haven't dug  deep into it, while trying to test this PR with my existing setup running `v2.71.7` with a postgres database, DBmigration failed after switching the package to `4.17.3`.

Here are my server logs

```
Nov 03 09:21:53 tofu zitadel[489125]: time=2026-11-03T09:21:53.768Z level=ERROR msg="migration failed" stream=runtime version=4.17.3 name=64_change_push_position err.kind=Unknown err.message="an unknown error occurred" err.id=LOG-ii6Pi err.parent="ERROR: t
ype eventstore.command2[] does not exist (SQLSTATE 42704)" err.reportLocation.filePath=github.com/zitadel/zitadel/internal/migration/migration.go err.reportLocation.lineNumber=71 err.reportLocation.functionName=github.com/zitadel/zitadel/internal/migration
.Migrate
Nov 03 09:21:53 tofu zitadel[489125]: time=2026-11-03T09:21:53.771Z level=ERROR msg="migration failed" stream=runtime version=4.17.3 err.kind=Unknown err.message="an unknown error occurred" err.id=LOG-Ao5ch err.parent="ERROR: type eventstore.command2[] doe
s not exist (SQLSTATE 42704)" err.reportLocation.filePath=github.com/zitadel/zitadel/cmd/setup/setup.go err.reportLocation.lineNumber=426 err.reportLocation.functionName=github.com/zitadel/zitadel/cmd/setup.executeMigration name=64_change_push_position sev
erity=ERROR code=42704 message="type eventstore.command2[] does not exist" detail="" hint=""
Nov 03 09:21:53 tofu zitadel[489125]: time=2026-11-03T09:21:53.772Z level=ERROR+6 msg="setup failed, skipping cleanup" stream=runtime version=4.17.3 err.kind=Unknown err.message="an unknown error occurred" err.id=LOG-ii6Pi err.parent="ERROR: type eventstor
e.command2[] does not exist (SQLSTATE 42704)" err.reportLocation.filePath=github.com/zitadel/zitadel/cmd/setup/setup.go err.reportLocation.lineNumber=144 err.reportLocation.functionName=github.com/zitadel/zitadel/cmd/setup.Setup.func1
Nov 03 09:21:53 tofu systemd[1]: zitadel.service: Main process exited, code=exited, status=1/FAILURE
Nov 03 09:21:53 tofu systemd[1]: zitadel.service: Failed with result 'exit-code'.
Nov 03 09:21:53 tofu systemd[1]: zitadel.service: Consumed 551ms CPU time over 752ms wall clock time, 69.1M memory peak.
```

The migration is expecting a type `type eventstore.command2[]`, which is not present, and considering their guideline is to migrate each major version one by one, my best guess is that its something v3 adds/fixes.
