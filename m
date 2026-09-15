From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Tue, 15 Sep 2026 10:56:16 +0000
Message-ID: <557896.rc4014792738@nixpkgs.nixlore.dev>
In-Reply-To: <557896.rc4013615150@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.rc4013615150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r4014792738
X-GitHub-Login: reckenrode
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

Probably a mistake moving over the existing hook. Since I fixed the issue with looking up subcommands on `PATH`, should I fix everything to use `swift build`, `swift package`, etc? That would be more idiomatic. Otherwise, I can fix this to use `swift-test` for consistency with the rest of the hook.
