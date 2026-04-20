From: "taylorhoward92" <taylorhoward92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-tools: init at 2.0.4
Date: Mon, 20 Apr 2026 10:29:38 +0000
Message-ID: <432725.rc3109970208@nixpkgs.nixlore.dev>
In-Reply-To: <432725.patch.54bdb7790a80@nixpkgs.nixlore.dev>
References: <432725@nixpkgs.nixlore.dev> <432725.patch.54bdb7790a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432725#discussion_r3109970208
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-tools/package.nix b/pkgs/by-name/gz/gz-tools/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  '';
> +
> +  doInstallCheck = true;
> +
> +  installCheckPhase = ''
> +    # Verify the binary exists and can be executed
> +    if [ -x "$out/bin/gz" ]; then
> +      "$out/bin/gz" --help >/dev/null || true

If you add `|| true` failures will go unnoticed.

It could be worth replacing `installCheckPhase` with `passthru.tests.version = testers.testVersion` which runs as a separate derivation and is the nixpkgs standard pattern. You can [see what I have done](https://github.com/NixOS/nixpkgs/pull/505237/files#diff-70ca258a4a28eb1b346d90770d850a2e22185781c2370de48233974c052653b0R49-R58).
