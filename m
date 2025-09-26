From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libclang: add enableClangToolsExtra flag
Date: Fri, 26 Sep 2025 02:51:00 +0000
Message-ID: <446207.c3336596288@nixpkgs.nixlore.dev>
In-Reply-To: <446207@nixpkgs.nixlore.dev>
References: <446207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446207#issuecomment-3336596288
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is a separate output not an option here? That would generally be cleaner, I think. (But of course require going through `staging`.)

That seems like it should be possible but is non-trivial, clang-tools-extra ends up with both headers in `$dev/include` and absolute paths of clang tidy related static libs and binaries in `$dev/lib/cmake/clang`.

darwin's bootstrap may be somewhat faster to iterate on with the option to skip building clang-tools-extra as it could be disabled for all but the final stage.

I think the ideal option if we want to do something non-trivial might be going further and trying to put clang-tools-extra in a separate package in llvmPackages.
