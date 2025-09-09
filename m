From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] k3s: replace `systemd` with `systemdMinimal`
Date: Tue, 09 Sep 2025 08:57:19 +0000
Message-ID: <441287.rc2332599342@nixpkgs.nixlore.dev>
In-Reply-To: <441287.rc2332506988@nixpkgs.nixlore.dev>
References: <441287@nixpkgs.nixlore.dev> <441287.rc2332506988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441287#discussion_r2332599342
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
> @@ -470,7 +466,6 @@ buildGoModule rec {
>          k3s_version = "k3s_" + lib.replaceStrings [ "." ] [ "_" ] (lib.versions.majorMinor version);
>        in
>        lib.mapAttrs (name: value: nixosTests.k3s.${name}.${k3s_version}) nixosTests.k3s;
> -    tests = passthru.mkTests k3sVersion;

It is an attribute set of the nixos module tests for the `k3sVersion` being built. This should stay.
