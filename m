From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hayagriva: add trespaul as maintainer
Date: Sun, 29 Mar 2026 13:39:51 +0000
Message-ID: <502492.rc3006228706@nixpkgs.nixlore.dev>
In-Reply-To: <502492.patch.0965ae890a2e@nixpkgs.nixlore.dev>
References: <502492@nixpkgs.nixlore.dev> <502492.patch.0965ae890a2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502492#discussion_r3006228706
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hayagriva/package.nix b/pkgs/by-name/ha/hayagriva/package.nix

As a maintainer, you may want to configure `updateScript` for the package and add the automatic check that the package prints its version when ran:

```suggestion

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];

  passthru.updateScript = nix-update-script { };

```

(make sure to check that the package actually prints its version when run with `--version`)
