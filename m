From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] non-mixer-xt, non-timeline-xt: init at 2.0.15, 2.0.9
Date: Mon, 19 Oct 2026 20:07:44 +0000
Message-ID: <573844.rc4318314715@nixpkgs.nixlore.dev>
In-Reply-To: <573844.patch.5ae635851f1b@nixpkgs.nixlore.dev>
References: <573844@nixpkgs.nixlore.dev> <573844.patch.5ae635851f1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573844#discussion_r4318314715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/non-timeline-xt/package.nix b/pkgs/by-name/no/non-timeline-xt/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    rm -f "$out/share/doc/non-timeline-xt/icon.png"
> +  '';
> +
> +  passthru.tests.help = runCommand "${finalAttrs.pname}-test-help" { } ''
> +    output="$(${finalAttrs.finalPackage}/bin/non-timeline-xt --help 2>&1)" || true
> +    [[ "$output" == *"Non-Timeline-XT ${finalAttrs.version}"* ]]
> +    touch $out
> +  '';

Why do we not use the versionCheckHook?
