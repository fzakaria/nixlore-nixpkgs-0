From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mitmproxy: fix build error and aioquic dependency issue
Date: Wed, 25 Feb 2026 21:22:52 +0000
Message-ID: <494138.rc2855575156@nixpkgs.nixlore.dev>
In-Reply-To: <494138.patch.5b77ac046cb8@nixpkgs.nixlore.dev>
References: <494138@nixpkgs.nixlore.dev> <494138.patch.5b77ac046cb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494138#discussion_r2855575156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
> @@ -37,6 +40,18 @@
> [...]
> +let
> +  # Workaround for https://github.com/mitmproxy/mitmproxy/pull/7953
> +  # nixpkgs' aioquic was updated to 1.3.0, which contains breaking changes that are unpatched in mitmproxy as of right now
> +  aioquic-1_2_0 = aioquic.overrideAttrs (old: {
> +    version = "1.2.0";
> +    src = fetchPypi {
> +      pname = "aioquic";
> +      version = "1.2.0";

```suggestion
      pname = "aioquic";
      inherit version;
```
