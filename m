From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sylkserver: init module
Date: Fri, 21 Nov 2025 07:27:43 +0000
Message-ID: <463656.rc2548801536@nixpkgs.nixlore.dev>
In-Reply-To: <463656.rc2548758204@nixpkgs.nixlore.dev>
References: <463656@nixpkgs.nixlore.dev> <463656.rc2548758204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463656#discussion_r2548801536
X-GitHub-Login: eljamm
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

If we add more tests in the future, `nixosTests.sylkserver` would become an attrset of tests, which would still work. IMO both are correct and the result is the same, but the current method looks better to me.
