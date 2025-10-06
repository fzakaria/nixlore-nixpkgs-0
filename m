From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris-free: Can't update games
Date: Mon, 06 Oct 2025 17:33:41 +0000
Message-ID: <446027.c3373005190@nixpkgs.nixlore.dev>
In-Reply-To: <446027@nixpkgs.nixlore.dev>
References: <446027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446027#issuecomment-3373005190
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Thank you for the video! I was able to reproduce the issue and have a couple of key findings:

The issue seems to be with `Lutris's GOG integration itself`. I tested the Flatpak version and encountered the same core error (minus the vulkaninfo issue, which appears unrelated to the update failure).

Regarding the vulkaninfo error: it seems the upstream issue is reproducible in the Lutris sandbox, but my GPUs are detected correctly. Although simply making it explicitly available in the FHS did not solve the issue, the linked patch appears to address the problem successfully.

I plan to investigate this further later. I recently added myself as a maintainer for this package and I am still getting familiar with its structure. There is an open PR to modernize it, and I'm hopeful that by completing that, we can resolve any missing dependencies or patch upstream issues that are worth patching soon.
