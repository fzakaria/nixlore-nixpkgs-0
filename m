From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Tue, 03 Nov 2026 05:27:15 +0000
Message-ID: <581583.c6596210078@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#issuecomment-6596210078
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iedame let me prefix this by saying I missed you when you left the first time and genuinely appreciated your return. I believe you tried to do something helpful without understanding the whole picture (and possibly as a favor to certain people who want to see Darwin removed entirely.)

> So you'd rather keep silently wasting macOS compute resources for years instead of just marking them as broken, which would actually prompt people to investigate what's wrong with these packages?

Checking Hydra summaries for broken builds (especially impactful ones) is something I and others do year-round. Marking a package as broken removes it from that tracking so we don't get the signal to investigate it. (And "broken" has been, to date, used sparingly.)

> The ones I marked as broken had been failing to build from 2018 to 2025, or never built at all.

I'm genuinely curious how you determined this. Were they continuously failing to build, or failing repeatedly as a function of other dependencies breaking? How did you collect that signal?

Repeated breakage is rather common across Nixpkgs, and is why we conduct survelliance. It's not an indication that a package is broken, just that packages struggle with our continuous updates.

You know why I'm upset with you? 1) Marking hundreds of packages as broken takes them and their dependents away from users (and Darwin is an embattled platform). 2) finding and fixing the incorrectly marked packages creates an extra workload on a small subteam. Ultimately, it's our (the darwin team)'s role to manage our platform.
