From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys-slang: init at 0-unstable-2025-12-15
Date: Mon, 05 Jan 2026 16:52:50 +0000
Message-ID: <472800.c3711269613@nixpkgs.nixlore.dev>
In-Reply-To: <472800@nixpkgs.nixlore.dev>
References: <472800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472800#issuecomment-3711269613
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > And I also noticed that [yosys-slang/GitRevision](https://github.com/povik/yosys-slang/blob/master/cmake/GitRevision.cmake) appears to retrieve the revision via Git, but the packaging approach in this PR does not currently support that. It would be great if this could be supported.
> 
> Is the issue that fetchFromGithub is not a git checkout per se and does not populate `.git`? Version information can also be supplied to cmake with `-DYOSYS_SLANG_REVISION=foo -DSLANG_REVISION=bar`.
> 
> If you'd like to see something changed upstream to make packaging easier feel free to make suggestions.

@povik  I think this can be addressed by setting `leaveDotGit = true` in `fetchFromGithub`, which would preserve the .git directory (~~Sorry, I forgot about this option earlier~~). With that in place, we wouldn’t need to make any changes upstream.
