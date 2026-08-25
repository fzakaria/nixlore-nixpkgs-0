From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pdns-recursor: add api.enable to start the built-in webserver
Date: Tue, 25 Aug 2026 17:18:44 +0000
Message-ID: <556253.c5414080413@nixpkgs.nixlore.dev>
In-Reply-To: <556253@nixpkgs.nixlore.dev>
References: <556253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556253#issuecomment-5414080413
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! I've added the API subtest you suggested — enabling `api.enable` with an `api_key`, waiting for port 8082, and asserting the authenticated request succeeds while the unauthenticated one gets rejected. I also added a small `/metrics` check, since the `api.enable` docs advertise the Prometheus endpoint. Verified locally with `nix-build -A nixosTests.pdns-recursor` — all subtests pass.

I'd also like to broaden the recursor test coverage (forwarding, DNSSEC, allow-from ACLs, `serveRFC1918`); I'll send that as a separate follow-up PR to keep this one focused on `api.enable`.
