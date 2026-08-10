From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config: document more options
Date: Mon, 10 Aug 2026 12:16:06 +0000
Message-ID: <551094.c5240006350@nixpkgs.nixlore.dev>
In-Reply-To: <551094@nixpkgs.nixlore.dev>
References: <551094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551094#issuecomment-5240006350
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So in a nutshell:

`pulseaudio`, `permittedInsecurePackages`, `packageOverrides` and `allowUnfreePredicate` seem to be the most problematic ones.

They will reject when defined multiple times. No matter what the second definition looks like.
Right now the second defintion is silently dropped. This is pretty gnarly because nobody predicts the order in which the files and the definitions get loaded. If you happen to have two definitions of say `allowUnfreePredicate` one of them doesn't work. And which one it is - that is basically luck.
