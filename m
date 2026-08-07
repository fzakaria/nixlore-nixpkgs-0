From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deno: Cannot load SQLite
Date: Fri, 07 Aug 2026 15:40:03 +0000
Message-ID: <550181.c5219064995@nixpkgs.nixlore.dev>
In-Reply-To: <550181@nixpkgs.nixlore.dev>
References: <550181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550181#issuecomment-5219064995
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR - here's a oneliner that should get you working for now if you don't want to pin to an older version

`DENO_SQLITE_PATH="$(ldd "$(which deno)" | grep "libsqlite3.so" | cut -d' ' -f3)" deno`

---

Top: Working deno, run ldd
Bottom: fetched matching libsqlite3.so the import grabs, run ldd, also run ldd on non-working deno
https://github.com/user-attachments/assets/66d6be73-6532-4d17-b874-2376cc7a4c75

https://github.com/user-attachments/assets/e48eb6c3-f80d-45ed-b792-52a5d7dd5b17

There's a conflict between the libsqlite3.so it fetches and tries to load vs the one already linked to deno

https://github.com/user-attachments/assets/fd26ef2c-e7d7-43cc-90e5-548b586481f9

---

If you force it to use the library deno is linked to it should probably work. It's at least not segfaulting

https://github.com/user-attachments/assets/a7affe76-48c3-4998-b5f2-b2a0fdba9c29

`DENO_SQLITE_PATH="$(ldd "$(which deno)" | grep "libsqlite3.so" | cut -d' ' -f3)" deno run -A file.ts`

---

cc: @ofalvai @Mynacol
Shall we drop linking to sqlite3 as this'll be a semi common usecase?
There could also be an argument for not linking to the other libraries upstream doesn't but the only one I could see people actually dlopen-ing would be `libzstd` and libraries seem to use the wasm version or another wasm copy of a separate zstd implementation.

Another option would be maybe submitting a change to `jsr:@db/sqlite`, maybe it can check for the symbols before loading libraries? 🤷
