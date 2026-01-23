From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.codeowners: init at 0.8.0
Date: Fri, 23 Jan 2026 12:52:53 +0000
Message-ID: <482664.rc2721082546@nixpkgs.nixlore.dev>
In-Reply-To: <482664.rc2718089156@nixpkgs.nixlore.dev>
References: <482664@nixpkgs.nixlore.dev> <482664.rc2718089156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482664#discussion_r2721082546
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/codeowners/default.nix b/pkgs/development/python-modules/codeowners/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ];
> +
> +  dependencies = [
> +    typing-extensions
> +  ];
> +
> +  nativeCheckInputs = [
> +    pkgs.git

Well when you use pkgs.git you're using the top level attr pkgs. that slows down eval and just generally isn't best practice. They're the same package, it just changes how you access the package
