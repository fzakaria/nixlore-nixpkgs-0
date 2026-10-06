From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrutiny: fix passthru.updateScript to update frontend
Date: Tue, 06 Oct 2026 11:36:00 +0000
Message-ID: <570688.rc4194756201@nixpkgs.nixlore.dev>
In-Reply-To: <570688.patch.e7209096604c@nixpkgs.nixlore.dev>
References: <570688@nixpkgs.nixlore.dev> <570688.patch.e7209096604c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570688#discussion_r4194756201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scrutiny/package.nix b/pkgs/by-name/sc/scrutiny/package.nix
> @@ -59,8 +57,9 @@ buildGoModule (finalAttrs: {
>      cp -r ${frontend finalAttrs}/* $out/share/scrutiny
>    '';
>  
> +  passthru.frontend = frontend finalAttrs;
>    passthru.tests.scrutiny = nixosTests.scrutiny;

```suggestion
  passthru = {
    frontend = frontend finalAttrs;
    tests.scrutiny = nixosTests.scrutiny;
```
