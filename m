From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gat: 0.27.3 -> 0.30.0
Date: Sun, 31 May 2026 20:56:28 +0000
Message-ID: <526457.c4588067448@nixpkgs.nixlore.dev>
In-Reply-To: <526457@nixpkgs.nixlore.dev>
References: <526457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526457#issuecomment-4588067448
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see anything wrong with doing the postFetch on all systems. I have added the fix, and given you credit using co-authorship.

That doesn't work. On `darwin` only the `rpgle.svg` will be kept. Doing `rm $out/docs/themes/RPGLE.svg` will reference the `rm $out/docs/themes/rpgle.svg` file on `darwin` meaning that both files will be gone (which will cause another hash-missmatch). The removal of the file should only be done on non `darwin` platforms.
