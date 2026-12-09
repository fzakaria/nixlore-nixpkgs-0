From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {s2n-tls,aws-c-cal}: build against aws-lc
Date: Wed, 09 Dec 2026 19:53:11 +0000
Message-ID: <599961.c7563825980@nixpkgs.nixlore.dev>
In-Reply-To: <599961@nixpkgs.nixlore.dev>
References: <599961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599961#issuecomment-7563825980
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do note that aws-c-io doesn't currently use s2n on Darwin, even though it's built against it. Without a magic env variable it fell back to apple SecureTransport as of a couple of months ago when we had to patch it due to fork safety reasons.

Since SecureTransport doesn't even support TLS 1.3 it seems like a more pressing matter?
