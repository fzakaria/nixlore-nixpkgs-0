From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: failure to copy the boot kernel image in the boot partition is not detected
Date: Tue, 05 May 2026 01:49:47 +0000
Message-ID: <500035.c4375947090@nixpkgs.nixlore.dev>
In-Reply-To: <500035@nixpkgs.nixlore.dev>
References: <500035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500035#issuecomment-4375947090
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be very surprised if the proposed solution would have prevented this. Writing a file and then immediately reading it back is going to be prone to exactly the same types of bugs as can cause the original issue. We have a function in `systemd-boot-builder.py` that's meant to atomically copy a file to its location on `/boot`, and any bug in that function that caused it to write zero bytes to the file is almost certainly going to be just as relevant to reading both files back to make sure they're the same; e.g. if there was a bug that caused us to behave as though the source was an empty file, then that bug will almost certainly affect the code that reads the source file a second time to compare against the destination, and we'll be unsurprised to find them both empty and throw no error.

Or, in this case, if there's a bug at all and it's not just disk corruption, it's *probably* in the synchronization of the FS; i.e. we fsync the files, but I believe we don't actually sync the directory listing, so it's possible that there's some surprising behavior where an overwritten file can come back as an empty file if the directory listing wasn't sync'd before a system crash or something. But in that case, reading the file is going to be looking at the same dirty listing in the kernel's page cache that caused the bug in the first place, so we'll just see the files the way we intended them and won't detect a bug.

What I'm saying is that, in general, reading a file when you already know what its contents should be is *extremely* likely to be prone to exactly the same bug that caused the file to be written wrong in the first place. Obviously this depends on the single-writer assumption; if other processes are writing to the same files, all bets are off, but that's just not something you can reasonably defend against. Disk corruption falls into this category, in that whatever created the corruption (whether it's the physical media or another piece of software writing to the file) is a separate event that changed file contents when we don't expect it. The single-writer assumption is a relatively sane one for us to have. Reading files back to make sure they are as we just wrote them, I think, serves almost no purpose except to check that the single-writer assumption hasn't been violated in the fraction of a second since we started writing the file. Given the very low likelihood of the single-writer assumption being violated at all, and the even lower likelihood of it being violated specifically within the small time window we'd be testing for, I just don't see a benefit to this.

We should check the thing I mentioned about the directory listing though. It would be surprising if the directory listing not being sync'd could result in a link name that points neither at the old nor the new file contents, but it's the most plausible source I see that may have caused this bug. Other than that, without any evidence that `systemd-boot-builder` is actually doing something wrong, I think we can't do anything better than just assume this instance was caused by file system corruption and say that violated the single-writer assumption, which I think represents a pathological scenario that we can't reasonably account for.
