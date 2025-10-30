From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta: custom remediation messages
Date: Thu, 30 Oct 2025 05:59:14 +0000
Message-ID: <456908.c3466239201@nixpkgs.nixlore.dev>
In-Reply-To: <456908@nixpkgs.nixlore.dev>
References: <456908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456908#issuecomment-3466239201
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> performance concerns

That's the reason I restrained myself to `listOf any` and didn't add any `handler` support: all the errors are still generated exclusively by looking at the bool `meta.broken`&c, and `meta.problems` are only ever accessed from the remediation branch. There's a logic to scan the list in `cudaPackages`, but that's the cost we already have been paying anyway
