From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-box: set CGO_ENABLED=0
Date: Thu, 22 Jan 2026 18:56:28 +0000
Message-ID: <481234.c3786141753@nixpkgs.nixlore.dev>
In-Reply-To: <481234@nixpkgs.nixlore.dev>
References: <481234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481234#issuecomment-3786141753
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I see no point in removing CGO support. If a user wants completely static builds, they can be downloaded from the project repo for a huge range of architectures.
On the other hand, Nix/NixOS makes all kinds of integrations with native libs/features easier. I think it makes sense to move in this direction, not the opposite.
For example, [upstream warns about `uTLS fingerprinting vulnerabilities`](https://sing-box.sagernet.org/configuration/shared/tls/#utls) and recommends NaiveProxy instead. If we enable NaiveProxy by default in nixpkgs - which seems logical - it will inevitably require native libraries anyway.
