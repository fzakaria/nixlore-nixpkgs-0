From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libphonenumber: downgrade deprecated-declarations errors to warnings
Date: Sat, 14 Mar 2026 15:20:44 +0000
Message-ID: <499321.c4060707909@nixpkgs.nixlore.dev>
In-Reply-To: <499321@nixpkgs.nixlore.dev>
References: <499321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499321#issuecomment-4060707909
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason I mentioned this is that `libphonenumber` is a library, and by pinning another library dependency to specific versions you can end up with multiple versions of that (in this case abseil) withing the same build closure of a downstream package.

Quoting from https://github.com/abseil/abseil-cpp/blob/master/FAQ.md#what-is-abi-and-why-dont-you-recommend-using-a-pre-compiled-version-of-abseil:

> Another possible way that you might run afoul of ABI issues is if you accidentally include two versions of Abseil in your program. Multiple versions of Abseil can end up within the same binary if your program uses the Abseil library and another library also transitively depends on Abseil (resulting in what is sometimes called the diamond dependency problem). In cases such as this you must structure your build so that all libraries use the same version of Abseil.

That's why I believe pinning to versioned packages should be avoided when building libraries.
