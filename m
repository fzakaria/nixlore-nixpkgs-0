From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.1.20
Date: Tue, 27 Jan 2026 07:06:41 +0000
Message-ID: <482651.rc2730557731@nixpkgs.nixlore.dev>
In-Reply-To: <482651.patch.710be23bf524@nixpkgs.nixlore.dev>
References: <482651@nixpkgs.nixlore.dev> <482651.patch.710be23bf524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482651#discussion_r2730557731
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code-bin/package.nix b/pkgs/by-name/cl/claude-code-bin/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +  inherit (manifest) version;
> +
> +  src = fetchurl {
> +    url = "${baseUrl}/${finalAttrs.version}/${platformKey}/claude";
> +    sha256 = platformManifestEntry.checksum;
> +  };
> +
> +  dontUnpack = true;

```suggestion
  dontUnpack = true;
  dontBuild = true;
  __noChroot = stdenvNoCC.hostPlatform.isDarwin;
```

There are sandbox-related issues on darwin when performing the version check hook.
