From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcpkg-tool: use structuredAttrs instead of passAsFile
Date: Tue, 24 Mar 2026 08:30:58 +0000
Message-ID: <502715.c4116316948@nixpkgs.nixlore.dev>
In-Reply-To: <502715@nixpkgs.nixlore.dev>
References: <502715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502715#issuecomment-4116316948
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To elaborate (I've been shooting off multiple PRs related to this so not all are explained very well): nixpkgs is moving towards a future where `__structuredAttrs` is enabled by default, but `passAsFile` does not work with `__structuredAttrs`.

`passAsFile` exists to safely pass around large variables between nix and the builder that would otherwise potentially cause "Argument list too long" errors, so instead of a variable `$var` the contents of the variable can be accessed via a file at `$varPath`.

However, with `__structuredAttrs` enabled, these variables are safely passed anyway in the environment, so one just has to be careful not to trigger the same "Argument list too long" inside the script. Using `printf "%s"` is safe because it's a shell builtin, and I've just tested the `/dev/stdin` trick on a 1000MB string and that also still works.
