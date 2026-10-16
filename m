From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microkit-sdk: init at 2.3.1
Date: Fri, 16 Oct 2026 14:50:32 +0000
Message-ID: <572133.rc4295948729@nixpkgs.nixlore.dev>
In-Reply-To: <572133.patch.acfa8d94bc2a@nixpkgs.nixlore.dev>
References: <572133@nixpkgs.nixlore.dev> <572133.patch.acfa8d94bc2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572133#discussion_r4295948729
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microkit-sdk/package.nix b/pkgs/by-name/mi/microkit-sdk/package.nix
> @@ -0,0 +1,234 @@
> [...]
> +  boards ? [ ],
> +  configs ? [ ],
> +}:
> +
> +let
> +  # seL4 revision from the manifest at the time of the Microkit release:
> +  # https://github.com/seL4/microkit-manifest/blob/c26cbe4e0c2ac60db925fb28b8cf9146f261bdcd/main.xml
> +  sel4Src = fetchFromGitHub {

I think it would be quite valueable to have both the seL4 source and the microkit source easily overridable. Hardcoding it in a `let` binding prevents that.
