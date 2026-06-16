From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: drop openssl_1_1
Date: Tue, 16 Jun 2026 08:35:01 +0000
Message-ID: <531298.rc3419249921@nixpkgs.nixlore.dev>
In-Reply-To: <531298.patch.76f58eeb64e4@nixpkgs.nixlore.dev>
References: <531298@nixpkgs.nixlore.dev> <531298.patch.76f58eeb64e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531298#discussion_r3419249921
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
> @@ -227,5 +228,9 @@ stdenv.mkDerivation (finalAttrs: {
>        "aarch64-linux"
>        "x86_64-linux"
>      ];
> +    problems.removal.message = "We have removed Python 3.3 package support ahead of upstream schedule but if you do not use any old packages, this should just work.";

This should be deprecated, but weirdly it doesn't emit a warning by default.
I'm pretty sure removal means that the package in nixpkgs will be removed soon and not that we have removed a feature of the package.
```suggestion
    problems.deprecated.message = "We have removed Python 3.3 package support ahead of upstream schedule but if you do not use any old packages, this should just work.";
```
