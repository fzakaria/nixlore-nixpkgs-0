From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-vpn: 4.16.5 -> 4.18.5
Date: Mon, 05 Oct 2026 07:09:57 +0000
Message-ID: <569789.c5989796926@nixpkgs.nixlore.dev>
In-Reply-To: <569789@nixpkgs.nixlore.dev>
References: <569789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569789#issuecomment-5989796926
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar thanks a lot for your review. After deeper testing locally, I see that having the latest Rust backend library `proton-vpn-api-core` (this branch retains 5.2.5; upstream requires at least 5.8.1) is really key for this package to function properly, even though it builds well. I believe will the needed dependency updates even some of my patches may not be needed.

In order the have the latest library we will need Rust dependencies from additional registries which is being addressed on:
- https://github.com/NixOS/nixpkgs/pull/568880
- https://github.com/NixOS/nixpkgs/pull/399775

I believe we should put effort in solving those first as well.
