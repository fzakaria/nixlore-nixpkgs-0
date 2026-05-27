From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openvino-genai: init at 2026.2.0.0
Date: Wed, 27 May 2026 17:06:27 +0000
Message-ID: <524922.rc3312492282@nixpkgs.nixlore.dev>
In-Reply-To: <524922.patch.174d70e22bc5@nixpkgs.nixlore.dev>
References: <524922@nixpkgs.nixlore.dev> <524922.patch.174d70e22bc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524922#discussion_r3312492282
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11980,6 +11980,14 @@ self: super: with self; {
> [...]
>  
> +  openvino-genai = callPackage ../development/python-modules/openvino-genai {
> +    openvino-genai-native = pkgs.openvino-genai.override { python3Packages = self; };
> +  };
> +
> +  openvino-tokenizers = callPackage ../development/python-modules/openvino-tokenizers {
> +    openvino-tokenizers-native = pkgs.openvino-tokenizers;
> +  };

This landed in the same commit, but the changes should instead be atomic.
