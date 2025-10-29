From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.packagesFromDirectory`: restore `recurseIntoDirectory` argument
Date: Wed, 29 Oct 2025 18:09:41 +0000
Message-ID: <437251.c3462948214@nixpkgs.nixlore.dev>
In-Reply-To: <437251@nixpkgs.nixlore.dev>
References: <437251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437251#issuecomment-3462948214
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the main branch never actually pointed to a commit that included those arguments!

Ah, that's correct. My PR description wasn't fully accurate. The _arguments_ weren't removed, but functionality was removed. When `lib.packagesFromDirectoryRecursive` was added in #270537, it _only_ ever used the provided `callPackage` argument. Subdirectories weren't treated specially at all.

In #392800, the ability to use the top-level `callPackage` for subdirectories was removed. That's the regression I'm interested in; the actual arguments to the function are more or less irrelevant to me. I'm happy to use different arguments, as long as the functionality (_not_ creating new scopes for subdirectories) is preserved.
