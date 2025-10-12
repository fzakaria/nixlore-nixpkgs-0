From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildComposerProject2: all FODs broken
Date: Sun, 12 Oct 2025 17:15:17 +0000
Message-ID: <451395.c3394963766@nixpkgs.nixlore.dev>
In-Reply-To: <451395@nixpkgs.nixlore.dev>
References: <451395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451395#issuecomment-3394963766
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still don’t quite understand the issue here. If there were a reliability problem with buildComposerProject2, we would likely have noticed it much earlier. How come this issue is only surfacing now?

Composer wasn't updated in a while: https://github.com/NixOS/nixpkgs/pull/435943

And we all know how hard FOD hash-changes are to spot, so I think 1.5 months in between checks out.

So, the problem is that if the `InstalledVersions.php` (and not sure what else) change, we have to update all FOD hashes.
While we could build tooling for that, I think innocent looking patch-updates are super-quickly merged by "drive-by mergers", so I'd expect us to only be able to fix behind stuff on `master`.

> That said, I would not advise to go back to the version 1 of the builder.

Since I only did interpreter work, can you elaborate?

On a quick glance it looked like the v1 approach was only dependent on the actual sources, nothing else.
