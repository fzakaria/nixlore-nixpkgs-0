From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macvim: 179 -> 181
Date: Thu, 23 Oct 2025 17:04:05 +0000
Message-ID: <454837.r3371227951@nixpkgs.nixlore.dev>
In-Reply-To: <454837@nixpkgs.nixlore.dev>
References: <454837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454837#pullrequestreview-3371227951
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I doubt that most of the contortions in this build are necessary these days, now that we have actual SDKs and modern Clang. I expect this can be made into a relatively normal package with at most making things like `ibtool(1)` available – which could be obtained either impurely or from our `darwin.xcode` package. That would also likely make it a lot less fragile with regards to the toolchain churn that has affected it a lot.

I won’t block on this, but I would strongly suggest trying it to increase future maintainability – the mixing of toolchains here is inherently fragile, and should be completely unnecessary. Our SDKs contain the same headers and stubs that the native toolchain links against, and all the frameworks are available. All we are missing is the proprietary tools for things like Interface Builder files and Metal – but those don’t depend on the compiler toolchain, so can be pulled into a build with fewer hacks than are used here currently.
