From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typescript: 5.9.3 -> 7.0.2
Date: Wed, 02 Sep 2026 19:48:06 +0000
Message-ID: <558890.rc3918016085@nixpkgs.nixlore.dev>
In-Reply-To: <558890.rc3917379038@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev> <558890.rc3917379038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890#discussion_r3918016085
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript_5/package.nix b/pkgs/by-name/ty/typescript_5/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/tsc";
> +
> +  passthru = {
> +    updateScript = nix-update-script {
> +      extraArgs = [
> +        "--version-regex=^v([\\d.]+)$"

Because TypeScript 7 came out not long ago, I am not sure if there will really be no patch updates in old major versions.
I do not use TypeScript 5 now and I am not the maintainer, so I am fine with stopping its updates.
But in that case, we should add `# nixpkgs-update: no auto update` rather than just deleting the update script.

https://github.com/nix-community/nixpkgs-update/blob/57f2db992e763f64e87e6f7173fd91f120be6380/doc/nixpkgs-maintainer-faq.md?plain=1#L27-L33

If we only delete the script, bot might create a PR to get updates from Repology. (I do not know the exact behavior here either.)
