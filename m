From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity_4: init at 4.0.0
Date: Mon, 07 Sep 2026 17:49:54 +0000
Message-ID: <559623.rc3951807376@nixpkgs.nixlore.dev>
In-Reply-To: <559623.patch.685a484d03b4@nixpkgs.nixlore.dev>
References: <559623@nixpkgs.nixlore.dev> <559623.patch.685a484d03b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559623#discussion_r3951807376
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audacity/package.nix b/pkgs/by-name/au/audacity/package.nix
> @@ -1,212 +1,207 @@
> [...]
> +    hash = "sha256-spB2+Z+l0vUi0AHbRyqJbbgfnv/v0VlIyUBXF1OFgFg=";
>    };
>  
>    patches = [
> -    # Introduced by https://github.com/Tencent/rapidjson/commit/b1c0c2843fcb2aca9ecc650fc035c57ffc13697c#diff-2f1bcf2729ff7c408adb0c2cc2cfa01602bd5646b05b3e4bc7e46b606035d249R21
> -    ./rapidjson.patch
> +    # https://github.com/musescore/muse_deps/pull/47
> +    (fetchpatch2 {

Could you put the patches directly in-tree instead of fetching them? As the upstream PRs haven't been merged yet, force-pushing them could make the commits orphaned.
