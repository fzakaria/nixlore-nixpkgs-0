From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-sdk: add license to be in complaince
Date: Thu, 08 Jan 2026 12:39:12 +0000
Message-ID: <477742.c3723692557@nixpkgs.nixlore.dev>
In-Reply-To: <477742@nixpkgs.nixlore.dev>
References: <477742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477742#issuecomment-3723692557
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Under the agreement the apple-sdk is defined as apple software.

Where is this from? We do not source the SDK from Xcode or the CLT. The SDK is not downloaded from any source that requires an Apple Developer Program membership or agreement to its terms. The package is sourced the software update catalogue and can be downloaded with `curl` (which is essentially what `fetchurl` does).

The package itself does not come with a license. If one opens it in the Installer app, no license is presented. It contains mostly the same things that are included in the `apple-sdk`. We attempt to remove things other than stubs, headers, and Swift modules (as well as vendored those from vendored packages). If any have been missed, that’s a bug in the packaging.

The remaining files are text-based stubs or Swift modules, which are generated upstream by tooling, and headers.. The headers have a mix of open source and other notices. What is the correct license to set on the SDK? I don’t know. When I added the package for the new SDK pattern last year, I followed historical practice in Nixpkgs by leaving it blank.

> To note: I am not a lawyer, please take my advice with a grain of salt. If you need advice please go look for a professionally trained lawyer.

This PR isn’t using the right license agreement. I don’t think this is straightforward. There are questions about what we are allowed to do for interoperability purposes (and potentially how we can continue supporting Darwin in Nixpkgs).
