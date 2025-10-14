From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: Deprecate botan2
Date: Tue, 14 Oct 2025 12:21:31 +0000
Message-ID: <445861.c3401516295@nixpkgs.nixlore.dev>
In-Reply-To: <445861@nixpkgs.nixlore.dev>
References: <445861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445861#issuecomment-3401516295
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think realistic use cases of Monotone today don't even hit Botan1 vulnerabilities… (even a server doesn't sign things in real time, just verifies client-submitted signatures and transmits pre-signed objects, so use of timing attacks is complicated; the other issues were in newer stuff than SHA1/RSA last when I checked — although SHA1-DC migration probably needs an explicit patch). 

EC stuff (on top of work stuff) doesn't help with getting around to try full migration, honestly, but I think I can quickly move botan2 inside Monotone (and keep it in a `let`) so that no _other_ use cases with larger functionality coverage is possible. Would it help?
