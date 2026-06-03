From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multi-scrobbler: init at 0.15.0
Date: Wed, 03 Jun 2026 13:43:17 +0000
Message-ID: <519119.c4612968224@nixpkgs.nixlore.dev>
In-Reply-To: <519119@nixpkgs.nixlore.dev>
References: <519119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519119#issuecomment-4612968224
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FoxxMD 

In `src/backend/common/index.ts` You set a fallback of `PROJECTDIR + .config` which is immutable to the Nix store. If you fell back to .config/multi-scrobbler (or whatever) those lines could be removed. [See this for a standard](https://specifications.freedesktop.org/basedir/latest/). This should be created if it doesn't exist.

The other thing is the projectDir, relevant in `src/backend/common/index.ts`, which should be created relative to the source root, rather than the `$PWD`.
