From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus-unwrapped: 26.11.14.04 -> 26.12.01.03, fix updateScript
Date: Thu, 03 Dec 2026 17:34:39 +0000
Message-ID: <597032.c7386733312@nixpkgs.nixlore.dev>
In-Reply-To: <597032@nixpkgs.nixlore.dev>
References: <597032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597032#issuecomment-7386733312
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you audited those PR branches that accidentally made into nixpkgs? Did any of them contain malicious code?

No worries! I went through them with Claude's help and found nothing malicious.

I checked the 13 PR builds, plus one more version (26.10.18.03) that wasn't from `main` either:

- 9 were from PRs that upstream later merged.
- 4 were from PRs that never got merged: EverestAPI/Olympus#164 (mod presets), EverestAPI/Olympus#167 (a download mirror, which upstream later added itself) and EverestAPI/Olympus#170 (keyboard and controller navigation, shipped twice). Their diffs were read in full.
- 1 (26.10.18.03) was a commit by the upstream maintainer that was replaced on `main` the next day.

One thing to note: 25.10.08.01 also pulled the `src/ui` submodule from the PR author's fork. It only added two buttons and some icons.

None of them changed the NuGet dependencies. The stable releases (25.11, 26.05, 26.11) have versions from `main`, so only unstable was affected.

The merged ones were searched for suspicious code rather than read line by line, so a second look is welcome.
