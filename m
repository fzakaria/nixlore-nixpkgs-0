From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: 1.29.1 -> 1.29.2
Date: Wed, 21 Oct 2026 18:07:47 +0000
Message-ID: <576835.c6323066875@nixpkgs.nixlore.dev>
In-Reply-To: <576835@nixpkgs.nixlore.dev>
References: <576835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576835#issuecomment-6323066875
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rustup uses the system cert store where available, so the concern isn't *too* high; so long as emSign's G3 cert isn't in your root trust store you should be fine. this just drops it from the fallback list and blocks the intermediates during cert verification in case it's still present in your root store.
