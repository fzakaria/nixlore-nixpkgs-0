From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.aotriton: 0.12b -> 0.13b
Date: Mon, 07 Dec 2026 00:23:53 +0000
Message-ID: <584256.c7467888795@nixpkgs.nixlore.dev>
In-Reply-To: <584256@nixpkgs.nixlore.dev>
References: <584256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584256#issuecomment-7467888795
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like bump from 0.12b to 0.13b increased amount of ninja tasks from 131k to 246k, and ninja updates terminal progress line in place using `\r`, and those updates probably count toward hydra build log limit...

All in all, there were no build errors. We just hit log limit during a "normal" build (AMD’s definition of "normal" 🙃).
I am not sure what the right fix is, maybe filter some log lines?
