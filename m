From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sylkserver: init module
Date: Fri, 21 Nov 2025 08:06:23 +0000
Message-ID: <463656.rc2548882097@nixpkgs.nixlore.dev>
In-Reply-To: <463656.rc2548758204@nixpkgs.nixlore.dev>
References: <463656@nixpkgs.nixlore.dev> <463656.rc2548758204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463656#discussion_r2548882097
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sylkserver/package.nix b/pkgs/by-name/sy/sylkserver/package.nix
> @@ -50,6 +52,17 @@ python3Packages.buildPythonApplication rec {
> [...]
> +  postInstall = ''
> +    for file in *.ini.sample; do
> +      install -Dm0644 $file $out/share/sylkserver/examples/''${file%.*}
> +    done
> +  '';
> +
> +  passthru = {
> +    tests = nixosTests.sylkserver;

Yeah you are right, it's more of a preference issue so let's just stop here.
