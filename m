From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sipsimple: init at 5.3.3.2
Date: Sat, 20 Sep 2025 12:08:58 +0000
Message-ID: <428896.rc2365608113@nixpkgs.nixlore.dev>
In-Reply-To: <428896.patch.bc5fb869bb6d@nixpkgs.nixlore.dev>
References: <428896@nixpkgs.nixlore.dev> <428896.patch.bc5fb869bb6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428896#discussion_r2365608113
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sipsimple/default.nix b/pkgs/development/python-modules/sipsimple/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +  pname = "python3-sipsimple";
> +  version = "5.3.3.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "AGProjects";
> +    repo = "python3-sipsimple";
> +    tag = "${version}-mac";

FYI, this doesn't mesh well with the automatic update script on python modules. Running it tries to update `version` to `5.3.3.2-mac`, and tries to fetch the archive of the `5.3.3.2-mac-mac` tag:

```
trying https://github.com/AGProjects/python3-sipsimple/archive/refs/tags/5.3.3.2-mac-mac.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
```

Either make the version *exactly* `5.3.3.2-mac` just like the upstream tag, or add a custom(ised) `passthru.updateScript` that drops the suffix in the `version` (though iunno why you'd even want to do that, extra effort for something purely visual and slightly wrong).

Please test for update scripts! They're added automatically in some ecosystems.
`nix-shell maintainers/scripts/update.nix --argstr package python3Packages.sipsimple`.

(I'll be fixing this by changing the version to `5.3.3.2-mac` and making `tag = version`, along with other issues with automatic updates in NGI-maintained pkgs in a treewide PR. Just wanted to let you know already that this is an issue to look out for.)
