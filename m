From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: avoid crashing when fds are closed by using `log::`
Date: Sat, 04 Apr 2026 00:42:28 +0000
Message-ID: <503032.c4185851369@nixpkgs.nixlore.dev>
In-Reply-To: <503032@nixpkgs.nixlore.dev>
References: <503032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503032#issuecomment-4185851369
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So FWIW, my original thought about this was that we could just redirect stdio to a pipe and process that ourself, so that we can ignore errors from the original stdio. Something like:
```rust
use nix::unistd;
use std::fs::File;
use std::io;
use std::thread;

let (mut reader, writer) = io::pipe()?;
let mut old_stdout = File::from(unistd::dup(&io::stdout())?);
let io_thread = thread::spawn(move || -> io::Result<()> {
    let _ = io::copy(&mut reader, &mut old_stdout)?;
    Ok(())
});
unistd::dup2_stdout(writer)?;
```
(For both stdout *and* stderr, obviously)

Except the `io::copy` would use some kind of tee-like thing that writes to both the original stdio and the journal, and doesn't care if the original stdio is closed and continues writing to the journal.

Granted, this doesn't have the extra benefits of better logging in general like we have here. But it avoids the need for command wrappers, and more importantly moves ownership over the presumed-breakable stdio handles to code that is explicitly aware of that problem.
