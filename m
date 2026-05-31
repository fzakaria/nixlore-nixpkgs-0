From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Sun, 31 May 2026 04:39:36 +0000
Message-ID: <458881.rc3329718529@nixpkgs.nixlore.dev>
In-Reply-To: <458881.rc2936990983@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.rc2936990983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r3329718529
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
> @@ -39,9 +39,16 @@ lib.fix (self: {
> [...]
> +    # Modify bootstrap config if any are added here
>      propagatedBuildInputs = [
>        self.cargoAuditHook
>      ];
> +
> +    passthru.bootstrap = self.cargoBuildHook.overrideAttrs {
> +      propagatedBuildInputs = [ ];
> +    };

Because it's hard to keep momentum on projects like these when I just get reviews that feel like bikesheds 5 months later. I'll see what I can do but also remember that when there are changes that annoy you, you are allowed to push to branches. I don't push this very much because it is easy to get burnt out of "what mistake did I make this time" for a PR.
