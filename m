From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Fix response file escaping
Date: Wed, 18 Nov 2026 23:38:24 +0000
Message-ID: <516579.c6994881934@nixpkgs.nixlore.dev>
In-Reply-To: <516579@nixpkgs.nixlore.dev>
References: <516579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516579#issuecomment-6994881934
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, the actual formatting depends on the current locale, and, in particular, does not necessarily match what the compiler expectes. Especially this fails when LC_ALL=C, which is the case e.g. with rusc. After analyzing how GCC and Clang parse these files, it seems that it is enough to enclose the string in double quotes and escape the backslashes and double quotes.

Perhaps one thing to add is that the compilers' parsing isn't locale-aware (right?), so therefore our quoting should not be either.
