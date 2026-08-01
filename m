From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrocket: 23.09 -> 24.12
Date: Sat, 01 Aug 2026 14:28:48 +0000
Message-ID: <534150.rc3695799450@nixpkgs.nixlore.dev>
In-Reply-To: <534150.patch.6704a346c053@nixpkgs.nixlore.dev>
References: <534150@nixpkgs.nixlore.dev> <534150.patch.6704a346c053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534150#discussion_r3695799450
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrocket/package.nix b/pkgs/by-name/op/openrocket/package.nix

I recommend using `--replace-fail` so that it will throw an error when it is no longer doing any replacement.
```suggestion
    substituteInPlace build.gradle --replace-fail \
      'url "https://jogamp.org/deployment/maven/"' \
      'url "https://www.jogamp.org/deployment/maven/"; allowInsecureProtocol = true'
```
