From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.spectacle: fix OCR runtime loading
Date: Wed, 22 Apr 2026 09:25:17 +0000
Message-ID: <512240.rc3122926455@nixpkgs.nixlore.dev>
In-Reply-To: <512240.patch.296f66161ac2@nixpkgs.nixlore.dev>
References: <512240@nixpkgs.nixlore.dev> <512240.patch.296f66161ac2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512240#discussion_r3122926455
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/plasma/spectacle/default.nix b/pkgs/kde/plasma/spectacle/default.nix
> @@ -13,7 +14,17 @@ in
> [...]
> +      hash = "sha256-HEgHsuajaF+WVMiRp0YKRmi+/NsIy5s8frwMJRIdDY8=";
> +    })
> +  ];
> +
> +  extraNativeBuildInputs = [ pkg-config ];
> +
>    extraBuildInputs = [
> +    tesseract

An even smaller nit: we don't have to hoist the `tesseract` definition outside anymore.
