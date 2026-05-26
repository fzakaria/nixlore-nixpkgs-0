From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: don't accidentally package electron-dist into .asar file
Date: Tue, 26 May 2026 07:22:14 +0000
Message-ID: <523841.c4541572943@nixpkgs.nixlore.dev>
In-Reply-To: <523841@nixpkgs.nixlore.dev>
References: <523841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523841#issuecomment-4541572943
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing with writableTmpDirAsHomeHook is that it does two things, creates a writable directory and sets HOME to it.
In this case, HOME is not required to be used. It's just used as temporary directory.
I'd say that using the hook indicates that one of the packages in the build wants to write to HOME and you can't work around it easily.

But sure, I can revert back to the previous solution for the two packages using it, if you want me to.
