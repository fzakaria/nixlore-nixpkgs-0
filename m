From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Sun, 14 Sep 2025 08:01:06 +0000
Message-ID: <440052.rc2347179095@nixpkgs.nixlore.dev>
In-Reply-To: <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2347179095
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concourse/package.nix b/pkgs/by-name/co/concourse/package.nix
> @@ -0,0 +1,174 @@
> [...]
> +    cp ${executable}/bin/concourse $out/bin/
> +    cp ${cni-plugins}/bin/* $out/bin
> +    cp -r ${resource-types} $out/resource-types
> +  '';
> +
> +  passthru = {
> +    tests = nixosTests.concourse;
> +    updateScript = writeShellScript "update-concourse" ''

imho this should also be put into a separate file
