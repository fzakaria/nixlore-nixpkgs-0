From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: add passthru.tests.withCheck derivation for glibc tests
Date: Tue, 06 Oct 2026 15:43:48 +0000
Message-ID: <565558.rc4197398067@nixpkgs.nixlore.dev>
In-Reply-To: <565558.patch.64a972151ba0@nixpkgs.nixlore.dev>
References: <565558@nixpkgs.nixlore.dev> <565558.patch.64a972151ba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565558#discussion_r4197398067
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix

Is there any reason you're doing `substituteInPlace` here rather than applying a patch?
The latter sounds easier maintenance-wise once we upgrade and all because then we can essentially `git am -3` the thing, solve all conflicts at once and move on.

In case you don't know already, you can do

```nix
replaceVars ./foo.patch {
  libidn2 = lib.getLib libidn2;
  # and so on
}
```

And then refer to it via `@libidn2@` in the patch-file.
