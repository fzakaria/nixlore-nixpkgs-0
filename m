From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] npq: init at 3.19.6
Date: Mon, 10 Aug 2026 20:30:45 +0000
Message-ID: <527855.rc3753131716@nixpkgs.nixlore.dev>
In-Reply-To: <527855.patch.9855777f8683@nixpkgs.nixlore.dev>
References: <527855@nixpkgs.nixlore.dev> <527855.patch.9855777f8683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527855#discussion_r3753131716
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/npq/package.nix b/pkgs/by-name/np/npq/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  # Skip the original npm build script
> +  dontNpmBuild = true;
> +
> +  # npq uses semantic-release in CI so we need to patch the version in package.json and package-lock.json
> +  postPatch = ''
> +    echo "Patching package.json version to ${finalAttrs.version}..."
> +    sed -i 's/"version": "0.0.0-development"/"version": "${finalAttrs.version}"/' package*.json
> +  '';

```suggestion
  dontNpmBuild = true;

  postPatch = ''
  	subsituteInPlace package*.json \
  	  --replace-fail '"version": "0.0.0-development"' '"version": "${finalAttrs.version}"'
  '';
```
