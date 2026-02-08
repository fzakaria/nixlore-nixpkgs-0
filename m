From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sun, 08 Feb 2026 07:48:29 +0000
Message-ID: <478575.c3866445161@nixpkgs.nixlore.dev>
In-Reply-To: <478575@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#issuecomment-3866445161
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MattSturgeon Seems that the packages got removed on Darwin because (somehow) musl got added as a dependency. So CI was right.

https://github.com/NixOS/nixpkgs/issues/488169

Edit: Yeah I somehow managed to miss the buildInputs of these packages, they need to be marked as Linux-only, since before they also effectively were (since the Darwin builder ignored them. Will fix later today.)
