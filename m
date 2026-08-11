From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] undertalemodcli: init at 0.9.1.2
Date: Tue, 11 Aug 2026 23:58:39 +0000
Message-ID: <492872.rc3762606974@nixpkgs.nixlore.dev>
In-Reply-To: <492872.patch.2d0d6fdff39e@nixpkgs.nixlore.dev>
References: <492872@nixpkgs.nixlore.dev> <492872.patch.2d0d6fdff39e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492872#discussion_r3762606974
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undertalemodcli/package.nix b/pkgs/by-name/un/undertalemodcli/package.nix

[`platforms` is meant for specifying upstream support](https://nixos.org/manual/nixpkgs/stable/#sec-allow-unsupported-system). You can mark darwin as broken if you suspect the package won't work there in its current form.

```suggestion
    platforms = with lib.platforms; (lib.intersectLists x86_64 (linux ++ windows)) ++ darwin;
    broken = stdenv.hostPlatform.isDarwin;
```

These seem to be the supported platforms according to https://github.com/UnderminersTeam/UndertaleModTool/blob/0324d3334fa4dd40e884dfaba3417e5b7bcb4e40/.github/workflows/publish_cli.yml#L18-L33
