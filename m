From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.virtualenv: make seeded pip prefer the system CA bundle
Date: Fri, 23 Oct 2026 12:51:18 +0000
Message-ID: <576573.r5628283621@nixpkgs.nixlore.dev>
In-Reply-To: <576573@nixpkgs.nixlore.dev>
References: <576573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576573#pullrequestreview-5628283621
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Things that I think should be changed
- certifi also has a `contents` function that does not use where internally, it should be patched to not return the vendored certs anymore. https://github.com/certifi/python-certifi/blob/b60466c9f2882d9cf088943c650b0faac06c080c/certifi/core.py#L47

Some additional thoughts:
- In addition we could also remove the cacert.pem file completely.
- At some point we are very close to replacing the whole file. (There is also a `exit_cacert_ctx` function, that might need to be created too)


This review applies also to #576525 #576524

I don't think I am a reference for this but wouldn't the review be easier if it where one PR instead of three?
