From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoneminder: use cacert bundle instead of vendored CakePHP CA bundle
Date: Fri, 23 Oct 2026 22:00:28 +0000
Message-ID: <577804.c6375596367@nixpkgs.nixlore.dev>
In-Reply-To: <577804@nixpkgs.nixlore.dev>
References: <577804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577804#issuecomment-6375596367
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay...

Surprises no. 1: Since when CakePHP vendors a CA bundle?
Surprises no. 2: ZoneMinder vendors CakePHP version... \*check notes\*... 2.10? While CakePHP's latest version is 5.4.3?
Surprises no. 3: CakePHP has actually stopped vendoring CA bundle since version 4.0 (it relies on `composer/ca-bundle` instead). Should ZoneMinder regularly updates its CakePHP version, this would not have been a problem...

Now, it seems like `ca-bundle.crt` from `cacerts` package is in a slightly different format than vendored `cacerts.pem` (it contains `-----BEGIN TRUSTED CERTIFICATE-----` sections). So I'll have to recheck if it will actually work. But ~~other than a minor comment~~, I think it looks OK.
