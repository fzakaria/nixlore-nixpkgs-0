From: "davidkern" <davidkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> {0.11.1, 0.12.2, 0.13.1}
Date: Sun, 04 Jan 2026 18:33:23 +0000
Message-ID: <476455.rc2659847073@nixpkgs.nixlore.dev>
In-Reply-To: <476455.rc2659763273@nixpkgs.nixlore.dev>
References: <476455@nixpkgs.nixlore.dev> <476455.rc2659763273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476455#discussion_r2659847073
X-GitHub-Login: davidkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracy/tracy-0.13.nix b/pkgs/by-name/tr/tracy/tracy-0.13.nix
> @@ -0,0 +1,99 @@
> [...]
> +  cpmSrcs = [
> +    (fetchFromGitHub {
> +      name = "zstd";
> +      owner = "facebook";
> +      repo = "zstd";
> +      rev = "v1.5.7";
> +      hash = "sha256-tNFWIT9ydfozB8dWcmTMuZLCQmQudTFJIkSr0aG7S44=";
> +    })

Agreed and thanks for the review.

Dependencies I'll definitely devendor in addition to the ones I already have are:
* zstd
* wayland-protocols
* nlohmann_json

Maybe freetype, though they are using VER-2-14-1 and nixpkgs is on VER-2-13-3.

ImGui is newer than nixpkgs, using a docking variant, and upstream patches it.
Capstone is 6.0.0-alpha5. I tried to use nixpkg's 5.0.3 but there are definitely API changes in 6.

I'd be hesitant to conform tracy to the nixpkgs versions in the case of ImGui and Capstone since they are foundational to what the profiler does.

That all said - we'll have around 75% of upstream devendored when this PR is ready. In the cases where we won't it will be because upstream is ahead of nixpkgs so we can conform those in the future.

If we ever do end up with a dependency which is behind nixpkgs and starts to be a burden on maintaining build tools, we can just drop that version of tracy.
