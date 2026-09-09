From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Wed, 09 Sep 2026 00:50:11 +0000
Message-ID: <557896.rc3963611164@nixpkgs.nixlore.dev>
In-Reply-To: <557896.rc3962964915@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.rc3962964915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3963611164
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/wrapper/wrapper.sh b/pkgs/development/compilers/swift/wrapper/wrapper.sh
> @@ -1,313 +0,0 @@
> [...]
> -    case "${extraBefore[i]}" in
> -    -target)
> -        i=$((i + 1))
> -        # On Darwin only, need to change 'aarch64' to 'arm64'.
> -        extraBefore[i]="${extraBefore[i]/aarch64-apple-/arm64-apple-}"
> -        # On Darwin, Swift requires the triple to be annotated with a version.
> -        # TODO: Assumes macOS.
> -        extraBefore[i]="${extraBefore[i]/-apple-darwin/-apple-macosx${MACOSX_DEPLOYMENT_TARGET:-11.0}}"

`swiftc` is no longer wrapped. The default behavior is to use the major version of the build platform. I can document this as a potentially breaking change, but it doesn’t affect SwiftPM, which has its own handling of deployment target.
