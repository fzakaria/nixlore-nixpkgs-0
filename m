From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl_wmbus: init at 1.1.0
Date: Sun, 17 May 2026 20:03:24 +0000
Message-ID: <470684.rc3255399983@nixpkgs.nixlore.dev>
In-Reply-To: <470684.patch.a868c5fdc775@nixpkgs.nixlore.dev>
References: <470684@nixpkgs.nixlore.dev> <470684.patch.a868c5fdc775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470684#discussion_r3255399983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtl_wmbus/package.nix b/pkgs/by-name/rt/rtl_wmbus/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  release_tag = "d2be82c";
> +  pname = "rtl-wmbus";
> +  version = "0-${release_tag}";
> +
> +  src = fetchFromGitHub {
> +    owner = "xaelsouth";
> +    repo = "rtl-wmbus";
> +    tag = release_tag;

```suggestion
stdenv.mkDerivation rec {
  pname = "rtl-wmbus";
  version = "0-${src.tag}";

  src = fetchFromGitHub {
    owner = "xaelsouth";
    repo = "rtl-wmbus";
    tag = "d2be82c";
```
