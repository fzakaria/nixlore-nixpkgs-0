From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/treefmt: add markdown-code-runner
Date: Tue, 22 Jul 2025 20:57:47 +0000
Message-ID: <427460.c3104809267@nixpkgs.nixlore.dev>
In-Reply-To: <427460@nixpkgs.nixlore.dev>
References: <427460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427460#issuecomment-3104809267
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then I fix some comments that were imho misplaced due to the auto formatting.

Just to comment on this with my formatting team hat on:

Trailing comments are moved to their own line in some scenarios ~~(iirc mostly just when they go over the line length),~~ however nixfmt has no way to know if the comment should be moved to before or after the line it was previously on.

In the common example of a comment trailing a binding, it probably is more likely that the comment relates to the variable binding, but in other scenarios that may not be the case.

In most scenarios we'd anticipate the author noticing the auto-formatting not matching their desired layout and manually tweaking it, especially if they have configured treefmt-on-save in their editor.

Perhaps it's worth discussing this in an issue on the nixfmt repo though, so that we can go through some concrete examples and/or get insight from other formatting team members more familiar with the actual implementation. Maybe there is a strong argument for assuming the comment should usually go above instead of below?
