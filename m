From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Tue, 15 Sep 2026 08:33:11 +0000
Message-ID: <557896.rc4013615150@nixpkgs.nixlore.dev>
In-Reply-To: <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r4013615150
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh b/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh
> @@ -0,0 +1,169 @@
> [...]
> +    local flagsArray=(
> +        -j "$buildCores"
> +        -c "${swiftpmBuildConfig-release}"
> +    )
> +    concatTo flagsArray swiftpmFlags swiftpmFlagsArray
> +
> +    echoCmd 'check flags' "${flagsArray[@]}"
> +    TERM=dumb swift test "${flagsArray[@]}"

This is inconsistent with the rest of the hook, which uses binaries like `swift-build`, `swift-package`, etc., rather than `swift test`. Is this deliberate?
