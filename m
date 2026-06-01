From: "pjz" <pjz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector: add preBuild check to catch stale sourceHash
Date: Mon, 01 Jun 2026 14:09:09 +0000
Message-ID: <525828.c4593366913@nixpkgs.nixlore.dev>
In-Reply-To: <525828@nixpkgs.nixlore.dev>
References: <525828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525828#issuecomment-4593366913
X-GitHub-Login: pjz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about not using the PR template, I didn't see it mentioned anywhere in the CONTRIBUTING document.  Ah, you mean the 'Assisted by:' clause.  Fair, I'll include it if I submit again.

>AFAICT check you're proposing would only work if a new record was added to manifest.yaml between version changes. I don't think it'd be consistent enough to include.

It basically checks to see that the manifest.yaml and go.mod track each other - if they don't match it makes noise.   Since rev = opentelemetry-collector-builder.src.rev; _that_ piece (the builder) is noticed if it's old or out of sync, but the versions of the other parts and pieces aren't checked - this checks them.  That said, I'll defer to you on what works better with the rest of the ecosystem, as you surely know it better than I do.

Thanks for your time and kindness @06kellyjac !
