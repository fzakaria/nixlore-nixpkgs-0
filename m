From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: fix runtime on .NET 8
Date: Thu, 19 Feb 2026 04:51:38 +0000
Message-ID: <491267.c3924679603@nixpkgs.nixlore.dev>
In-Reply-To: <491267@nixpkgs.nixlore.dev>
References: <491267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491267#issuecomment-3924679603
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense, thanks for the context. I hadn't thought about it from the "AniDB needs deterministic codec strings" angle, but that explains both the prerelease status and why the module is shipped prebuilt.

@zeromind apologies for the framing in my earlier comment. I should have asked on IRC or filed an issue before assuming. I'll know where to go next time.

We've landed on the `rollForward` approach for now: patch the B8293 `runtimeconfig.json` so it runs on .NET 8 instead of requiring the EOL .NET 6. Same binaries, same MediaInfo version, same AniDB module. We'll keep an eye on the upstream repo for when a stable release lands and update then.
