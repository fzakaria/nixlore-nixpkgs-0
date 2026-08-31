From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] installAgentSkills: init hook and convert various
Date: Mon, 31 Aug 2026 10:44:02 +0000
Message-ID: <558216.rc3893714002@nixpkgs.nixlore.dev>
In-Reply-To: <558216.patch.172f42efb7c3@nixpkgs.nixlore.dev>
References: <558216@nixpkgs.nixlore.dev> <558216.patch.172f42efb7c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558216#discussion_r3893714002
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/worktrunk/package.nix b/pkgs/by-name/wo/worktrunk/package.nix
> @@ -30,6 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    nativeBuildInputs = [
>      installShellFiles
> +    installAgentSkills
>    ];
>  
>    postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''

`plugins/worktrunk/skills` duplicates `skills`, so this installs both skills twice and will fail once collision handling is fixed.

```suggestion
    installAgentSkills
  ];

  dontInstallAgentSkills = true;

  postInstall = ''
    installSkill skills/worktrunk worktrunk
    installSkill skills/wt-switch-create worktrunk
  ''
  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
