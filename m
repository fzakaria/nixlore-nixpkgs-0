From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modctl: init at 0.2.2
Date: Mon, 29 Jun 2026 13:23:23 +0000
Message-ID: <534946.rc3492010298@nixpkgs.nixlore.dev>
In-Reply-To: <534946.rc3489233645@nixpkgs.nixlore.dev>
References: <534946@nixpkgs.nixlore.dev> <534946.rc3489233645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534946#discussion_r3492010298
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modctl/package.nix b/pkgs/by-name/mo/modctl/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    $out/bin/modctl --help > /dev/null
> +    $out/bin/modctl version --log-dir="$TMPDIR" --storage-dir="$TMPDIR" 2>&1 | grep -q "v${version}"
> +    runHook postInstallCheck
> +  '';

@GBHU753 consider reverting to cacd8e4dbbc39926977c68cb1ba9b0de86e3ae2d
