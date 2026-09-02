From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typescript: 5.9.3 -> 7.0.2
Date: Wed, 02 Sep 2026 18:31:02 +0000
Message-ID: <558890.rc3917379038@nixpkgs.nixlore.dev>
In-Reply-To: <558890@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890#discussion_r3917379038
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

Because we separated the versions in the same repository, adding a version check to `updateScript` may help skip unintended updates.

```suggestion
        "--version-regex=^v(5\\.[\\d.]+)$"
```
