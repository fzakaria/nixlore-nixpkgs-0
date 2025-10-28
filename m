From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: 3.6.18 -> 3.7.6
Date: Tue, 28 Oct 2025 04:58:28 +0000
Message-ID: <456356.rc2467909814@nixpkgs.nixlore.dev>
In-Reply-To: <456356.patch.b99f95e15865@nixpkgs.nixlore.dev>
References: <456356@nixpkgs.nixlore.dev> <456356.patch.b99f95e15865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456356#discussion_r2467909814
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix

```suggestion
      hmclJdk' = hmclJdk.override {
        enableJavaFX = true; # Necessary for hardware acceleration.
      };
in
''
     runHook preFixup

     makeBinaryWrapper ${hmclJdk'}/bin/java $out/bin/hmcl \
```
Since we're actually using `hmclJdk` as hmcl's jdk, we should still reference this input here.
