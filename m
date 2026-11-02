From: "mirdukkkkk" <mirdukkkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GraphQL-core: Denial of service via memory leak in aborted validations
Date: Mon, 02 Nov 2026 21:01:50 +0000
Message-ID: <580835.c6588360248@nixpkgs.nixlore.dev>
In-Reply-To: <580835@nixpkgs.nixlore.dev>
References: <580835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580835#issuecomment-6588360248
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be a false positive.

The affected version range specified in GHSA-mpqx-q82w-9x46 is `>= 3.3.0a3, < 3.3.1`.

Nixpkgs currently packages `graphql-core` 3.2.7 for both Python 3.13 and Python 3.14.

I've checked the upstream source at tag [`[v3.2.7](https://github.com/graphql-python/graphql-core/blob/v3.2.7/src/graphql/validation/validate.py)`](https://github.com/graphql-python/graphql-core/blob/v3.2.7/src/graphql/validation/validate.py). Its `on_error()` implementation raises `ValidationAbortedError` (the exception class), creating a new exception instance on each invocation.

The vulnerability in 3.3.0 was caused by repeatedly raising a shared module-level exception instance, which does not occur in 3.2.7.

Could the security tracker please reconsider the affected version range for these packages?
