From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fleet-{desktop,orbit}: init at 1.55.0
Date: Sat, 30 May 2026 13:33:03 +0000
Message-ID: <525702.rc3328809109@nixpkgs.nixlore.dev>
In-Reply-To: <525702.patch.7e52e1b78e19@nixpkgs.nixlore.dev>
References: <525702@nixpkgs.nixlore.dev> <525702.patch.7e52e1b78e19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525702#discussion_r3328809109
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fleet-orbit/package.nix b/pkgs/by-name/fl/fleet-orbit/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "fleetdm";
> +    repo = "fleet";
> +    rev = commit;
> +    hash = "sha256-gaS6A9Zfpb/VMQMAO5qI0lIaohD8jj4KWFRTU0OeqMo=";
> +  };

```suggestion
buildGoModule (finalAttrs: {
  pname = "fleet-orbit";
  version = "1.55.0":
  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "fleetdm";
    repo = "fleet";
    tag = "fleet-v${finalAttrs.version}" ;
    hash = "sha256-gaS6A9Zfpb/VMQMAO5qI0lIaohD8jj4KWFRTU0OeqMo=";
  };
```
First time I see someone pin a version like this.

Does this has advantages over the more widely used way I suggest ?

+ tag is usually prefered over rev
+ they tag `fleet-v*.*.*`. See https://github.com/fleetdm/fleet/releases
