From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk_6_0: fix build with enableExperimental
Date: Fri, 16 Oct 2026 20:51:09 +0000
Message-ID: <572178.rc4299217368@nixpkgs.nixlore.dev>
In-Reply-To: <572178.patch.fb7345820937@nixpkgs.nixlore.dev>
References: <572178@nixpkgs.nixlore.dev> <572178.patch.fb7345820937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572178#discussion_r4299217368
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webkitgtk_6_0/package.nix b/pkgs/by-name/we/webkitgtk_6_0/package.nix

Maybe add to `passthru.tests` to make it less likely to break in the future? Though I'm afraid I can't promise I'll always run it due to the long build times of webkitgtk.

```suggestion
    tests = {
      experimental = webkitgtk_6_0.override {
        enableExperimental = true;
        inherit gtk4;
      };
      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
    };
```

Instead of duplicating the override here, we could also have `experimental_4_1` and `experimental_6_0`. Either approach is kinda meh. Unfortunately we cannot use `finalAttrs.finalPackage` here. Lmk if you have a better idea.
