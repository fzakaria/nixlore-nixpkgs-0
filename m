From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kmymoney
Date: Fri, 20 Nov 2026 00:35:49 +0000
Message-ID: <590671.c7026510082@nixpkgs.nixlore.dev>
In-Reply-To: <590671@nixpkgs.nixlore.dev>
References: <590671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590671#issuecomment-7026510082
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure comes from kmymoney -> woob -> python-jose. python-jose was marked insecure in #584106 (see #583046), and it's basically abandoned upstream with open unfixed vulns (mpdavis/python-jose#398, mpdavis/python-jose#414, mpdavis/python-jose#413), so fixing it isn't viable.

woob also looks abandoned (last release 3.7, 29 oct 2024), so waiting for it to drop python-jose isn't realistic either. its core never uses jose, only two bank modules do, just to read unverified claims, so i'm swapping it for pyjwt in woob. builds fine here, will open a pr.
