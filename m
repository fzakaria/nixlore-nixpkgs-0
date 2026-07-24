From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: separate `writeNu`'s shebang from script contents
Date: Fri, 24 Jul 2026 14:48:51 +0000
Message-ID: <542991.rc3646175123@nixpkgs.nixlore.dev>
In-Reply-To: <542991.rc3643162665@nixpkgs.nixlore.dev>
References: <542991@nixpkgs.nixlore.dev> <542991.rc3643162665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542991#discussion_r3646175123
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/test.nix b/pkgs/build-support/writers/test.nix
> @@ -254,6 +254,23 @@ recurseIntoAttrs {
> [...]
> +        script = writeNu "test-writers-nushell-doc-comment" ''
> +          # Doc comment example
> +          def main [] {}
> +        '';
> +      in
> +      runCommand "test-writers-nushell-doc-comment" { } ''
> +        ${script} --help > help
> +        grep -F "Doc comment example" help

I get that it's checking for the existence of the doc comment in the help. What I don't know is whether the absence of the doc comment in the help will cause the test to fail.
