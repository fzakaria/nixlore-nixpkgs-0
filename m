From: "crertel" <crertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grok-build: init @ 0.2.82
Date: Fri, 03 Jul 2026 17:35:40 +0000
Message-ID: <538004.rc3521239621@nixpkgs.nixlore.dev>
In-Reply-To: <538004.rc3519508559@nixpkgs.nixlore.dev>
References: <538004@nixpkgs.nixlore.dev> <538004.rc3519508559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538004#discussion_r3521239621
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grok-build/package.nix b/pkgs/by-name/gr/grok-build/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    tests = {
> +      version = testers.testVersion {
> +        package = grok-build;
> +        version = "grok ${finalAttrs.version}";
> +      };
> +      agent-symlink = runCommand "grok-build-agent-symlink-test" { } ''
> +        test "$(readlink -n ${grok-build}/bin/agent)" = grok
> +        ${grok-build}/bin/agent --version | grep -Fq "grok ${finalAttrs.version}"

So, checking for broken symlinks is automatic--the idea of this test is just to assert that we really do intend two different entry points get installed. Agreed that it could live in `installCheckPhase`.
