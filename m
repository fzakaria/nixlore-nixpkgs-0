From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisparr_3: init at 3.6.2-release.1727
Date: Mon, 28 Sep 2026 23:20:46 +0000
Message-ID: <541612.rc4127976954@nixpkgs.nixlore.dev>
In-Reply-To: <541612.rc4060546885@nixpkgs.nixlore.dev>
References: <541612@nixpkgs.nixlore.dev> <541612.rc4060546885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541612#discussion_r4127976954
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisparr_3/package.nix b/pkgs/by-name/wh/whisparr_3/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +    package_info = writeText "${finalAttrs.pname}-package_info" (
> +      lib.generators.toKeyValue { } {
> +        PackageAuthor = "[NixOS](https://nixos.org)";
> +        PackageVersion = finalAttrs.version;
> +        UpdateMethod = "External";
> +        UpdateMethodMessage = "Whisparr is managed by Nix. Update it through your system configuration.";
> +      }
> +    );

I would argue that, even though it could be inlined, it belongs in passthru for the same reason as the frontend: using `writeText` makes it a separate, requisite derivation, and placing it in passthru allows for overrides. Inlining the text directly in bash also seems a bit brittle to me, because then you have to worry about escaping things. Not a strongly held opinion though if you or others disagree.
