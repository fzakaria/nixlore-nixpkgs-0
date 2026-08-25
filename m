From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: init at 0.1.6-alpha.1
Date: Tue, 25 Aug 2026 16:12:42 +0000
Message-ID: <554081.c5413297761@nixpkgs.nixlore.dev>
In-Reply-To: <554081@nixpkgs.nixlore.dev>
References: <554081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554081#issuecomment-5413297761
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it now builds properly. I had to update the build process.

- Keeping `.git/` during fetch to capture the git commit hash.
  - This avoids adding `git` as a build-time dependency through a tempfile + env variables. If the build script needs more than `git rev-parse`, then I'll just include `git`.
- Set the build profile to official to avoid having the "DSH Local Build <commit_hash>" brand
