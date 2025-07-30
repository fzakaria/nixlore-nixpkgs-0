From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.9.4
Date: Wed, 30 Jul 2025 00:51:20 +0000
Message-ID: <429463.rc2241304323@nixpkgs.nixlore.dev>
In-Reply-To: <429463.patch.7db71df6a353@nixpkgs.nixlore.dev>
References: <429463@nixpkgs.nixlore.dev> <429463.patch.7db71df6a353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429463#discussion_r2241304323
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +maven.buildMavenPackage {
> +  inherit pname version;
> +
> +  src = fetchFromGitLab {
> +    owner = "filius1";
> +    repo = pname;
> +    # they seem to have stopped using the "v" prefix since 2.9.3
> +    tag = version;

```suggestion
    repo = finalAttrs.pname;
    # they seem to have stopped using the "v" prefix since 2.9.3
    tag = finalAttrs.version;
```
