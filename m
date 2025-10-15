From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lomiri.*: Fix CMake 4 compat
Date: Wed, 15 Oct 2025 09:34:07 +0000
Message-ID: <450821.c3405479082@nixpkgs.nixlore.dev>
In-Reply-To: <450821@nixpkgs.nixlore.dev>
References: <450821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450821#issuecomment-3405479082
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do actually still have the build log! And for once i didn't accidentally override it with a new build... [dbus-cpp-log.txt](https://github.com/user-attachments/files/22921459/dbus-cpp-log.txt)

Thanks!

- `AsyncExecutionLoadTest.RepeatedlyInvokingAnAsyncFunctionWorks` is hammering DBus with 5x100 requests, counts how many succeeded, and hopes to have exactly 500 successful roundtrips within 10 minutes. No reporting on what the error was that a DBus request may've run into, so hard to say why 22 of those requests failed.
  Will keep that suite enabled for now and try to make a patch that prints more useful information, to see if this is just a spurious issue with DBus (and thus not worth blocking the build on) or something that's fixable in the setup.
- `Executor.TimeoutsAreHandledCorrectly` indicates that some memory corruption is happening somewhere (`malloc(): unaligned fastbin chunk detected`). Don't know a fix OTTOMH, and I can't reproduce it.
  I'll report it upstream and disable the affected suite, in hopes that this is an issue specifically with the way this test is written…
