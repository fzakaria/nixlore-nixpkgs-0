From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grok-build: init @ 0.2.82
Date: Fri, 03 Jul 2026 11:19:00 +0000
Message-ID: <538004.rc3519503296@nixpkgs.nixlore.dev>
In-Reply-To: <538004.patch.3b7103bd9184@nixpkgs.nixlore.dev>
References: <538004@nixpkgs.nixlore.dev> <538004.patch.3b7103bd9184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538004#discussion_r3519503296
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grok-build/package.nix b/pkgs/by-name/gr/grok-build/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +        test "$(readlink -n ${grok-build}/bin/agent)" = grok
> +        ${grok-build}/bin/agent --version | grep -Fq "grok ${finalAttrs.version}"
> +        touch $out
> +      '';
> +      help = runCommand "grok-build-help-test" { } ''
> +        output="$(${grok-build}/bin/grok --help)"
> +        echo "$output" > $out
> +        echo "$output" | grep -Fq "Usage: grok"

These likely belong in installCheckPhase vs. passthru tests since they are quick and won't need to touch $out.
