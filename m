From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: avoid crashing when fds are closed by using `log::`
Date: Sat, 04 Apr 2026 07:50:18 +0000
Message-ID: <503032.c4186705719@nixpkgs.nixlore.dev>
In-Reply-To: <503032@nixpkgs.nixlore.dev>
References: <503032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503032#issuecomment-4186705719
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So FWIW, my original thought about this was that we could just redirect stdio to a pipe and process that ourself, so that we can ignore errors from the original stdio. Something like:
>
> ```rust
> use nix::unistd;
> use std::fs::File;
> use std::io;
> use std::thread;
> 
> let (mut reader, writer) = io::pipe()?;
> let mut old_stdout = File::from(unistd::dup(&io::stdout())?);
> let io_thread = thread::spawn(move || -> io::Result<()> {
>     let _ = io::copy(&mut reader, &mut old_stdout)?;
>     Ok(())
> });
> unistd::dup2_stdout(writer)?;
> ```
>
> (For both stdout _and_ stderr, obviously)

This would indeed be a nice more 'minimal' solution. Neat with the `nix::unistd::dup2_stdout`, that saves some boilerplate.

> Except the `io::copy` would use some kind of tee-like thing that writes to both the original stdio and the journal, and doesn't care if the original stdio is closed and continues writing to the journal.

`io::copy` behaves basically equivalent to the current implementation, right? so might be fine for now as long as we ignore any errors it might produce?

> Granted, this doesn't have the extra benefits of better logging in general like we have here. But it avoids the need for command wrappers, and more importantly moves ownership over the presumed-breakable stdio handles to code that is explicitly aware of that problem.

It also avoids the problem of "there is a stdout around that we should avoid writing to", so that is good. On shutdown I think we have to close the fd and join the copy thread explicitly, to avoid missing in-flight data, but that seems doable (and if there's any code path where we forget, the consequence is missed logging, not a crash, so that's better).
