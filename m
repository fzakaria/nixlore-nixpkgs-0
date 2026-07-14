From: "josephst" <josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] recyclarr: fix dotnetBuild and dotnetInstall race conditions by building single output
Date: Tue, 14 Jul 2026 14:53:35 +0000
Message-ID: <540119.rc3580073997@nixpkgs.nixlore.dev>
In-Reply-To: <540119.patch.83bb5754468a@nixpkgs.nixlore.dev>
References: <540119@nixpkgs.nixlore.dev> <540119.patch.83bb5754468a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540119#discussion_r3580073997
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recyclarr/package.nix b/pkgs/by-name/re/recyclarr/package.nix

```suggestion
    tests.version = testers.testVersion {
      package = finalAttrs.finalPackage;
      command = ''RECYCLARR_CONFIG_DIR="$TMPDIR/recyclarr" recyclarr --version'';
      version = "v${finalAttrs.version}";
    };
```
