From: "taylorhoward92" <taylorhoward92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-tools: init at 2.0.4
Date: Mon, 20 Apr 2026 10:29:39 +0000
Message-ID: <432725.rc3109970212@nixpkgs.nixlore.dev>
In-Reply-To: <432725.patch.54bdb7790a80@nixpkgs.nixlore.dev>
References: <432725@nixpkgs.nixlore.dev> <432725.patch.54bdb7790a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432725#discussion_r3109970212
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-tools/package.nix b/pkgs/by-name/gz/gz-tools/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    if [ -x "$out/bin/gz" ]; then
> +      "$out/bin/gz" --help >/dev/null || true
> +    fi
> +  '';
> +
> +  passthru = {
> +    updateScript = nix-update-script {
> +      attrPath = "gz-tools";

Upstream tags look like `gz-tools2_2.0.3` so you will need to use a regex so `nix-update` doesn't pick up unrelated refs. Suggest:

```nix
updateScript = nix-update-script {
  extraArgs = [ "--version-regex=gz-tools${lib.versions.major version}_([\\d\\.]+)" ];
};
```
