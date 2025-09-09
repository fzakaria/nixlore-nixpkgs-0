From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] k3s: replace `systemd` with `systemdMinimal`
Date: Tue, 09 Sep 2025 08:46:20 +0000
Message-ID: <441287.rc2332560827@nixpkgs.nixlore.dev>
In-Reply-To: <441287.rc2332506988@nixpkgs.nixlore.dev>
References: <441287@nixpkgs.nixlore.dev> <441287.rc2332506988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441287#discussion_r2332560827
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
> @@ -470,7 +466,6 @@ buildGoModule rec {
>          k3s_version = "k3s_" + lib.replaceStrings [ "." ] [ "_" ] (lib.versions.majorMinor version);
>        in
>        lib.mapAttrs (name: value: nixosTests.k3s.${name}.${k3s_version}) nixosTests.k3s;
> -    tests = passthru.mkTests k3sVersion;

=> https://github.com/NixOS/nixpkgs/pull/441287/commits/f233c6176500e1e618d0077d633ed08ee9163958

Because it is simply testing the version, and we should use `versionCheckHook` for that.
