From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: simplify airgap images passthru
Date: Wed, 03 Sep 2025 16:16:56 +0000
Message-ID: <434812.rc2319474384@nixpkgs.nixlore.dev>
In-Reply-To: <434812.patch.f2faac4d0c43@nixpkgs.nixlore.dev>
References: <434812@nixpkgs.nixlore.dev> <434812.patch.f2faac4d0c43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434812#discussion_r2319474384
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
> @@ -481,10 +458,13 @@ buildGoModule rec {
>        lib.mapAttrs (name: value: nixosTests.k3s.${name}.${k3s_version}) nixosTests.k3s;
>      tests = passthru.mkTests k3sVersion;
>      updateScript = updateScript;
> +    imagesList = throw "k3s.imagesList was removed";
> +    airgapImages = throw "k3s.airgapImages was renamed to k3s.airgap-images";

I've realized that adding an alias to tests makes tests to not pass for nix-build:

https://github.com/user-attachments/assets/80331dc8-86b8-4c0b-942a-9cdf0eeca2b3

(I happen to not use `nix-build` since I use `nix build`. So I excuse myself for this.)
