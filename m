From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {folly,fizz,mvfst,wangle,fbthrift,fb303,edencommon,watchman}: 2025.09.15.00 -> 2025.10.13.00
Date: Tue, 14 Oct 2025 21:31:19 +0000
Message-ID: <452049.rc2430533043@nixpkgs.nixlore.dev>
In-Reply-To: <452049.patch.186ef5ae3057@nixpkgs.nixlore.dev>
References: <452049@nixpkgs.nixlore.dev> <452049.patch.186ef5ae3057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452049#discussion_r2430533043
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edencommon/package.nix b/pkgs/by-name/ed/edencommon/package.nix
> @@ -76,9 +76,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +            "ProcessInfoCache.addFromMultipleThreads"
> +          ]
> +          ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +            # https://git.lix.systems/lix-project/lix/issues/913 and CppNix
> +            # equivalent; remove after those are fixed.
> +            "UnixSocket.sendDataAndFiles"
> +          ]
> +        ))

I don’t want to include workarounds for this implementation issue in Nixpkgs. There are a huge number of packages that break because of this regression, and it would be extremely noisy to merge hacks for it that would need to be reverted later. It has already been fixed in stable releases of Nix, I have a version of my stack for Lix up that fixes the bug that caused it to be reverted last time, and it can be worked around by end users by setting `build-dir`.
