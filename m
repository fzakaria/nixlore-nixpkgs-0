From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: fix patch hash
Date: Thu, 05 Nov 2026 02:32:42 +0000
Message-ID: <583143.rc4475914198@nixpkgs.nixlore.dev>
In-Reply-To: <583143.patch.8bb18df056ab@nixpkgs.nixlore.dev>
References: <583143@nixpkgs.nixlore.dev> <583143.patch.8bb18df056ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583143#discussion_r4475914198
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -523,7 +523,7 @@ stdenv.mkDerivation (
>          (fetchpatch2 {
>            name = "openapv-1.1-compat.patch";
>            url = "https://code.ffmpeg.org/FFmpeg/FFmpeg/commit/c54710db21c1827dbc3e47658a562525af0fe528.patch";

```suggestion
          url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/c54710db21c1827dbc3e47658a562525af0fe528";
```
…and then update the hash below.

sorry, this is our fault (we wrote the original code here). we forgot about the patch stability problem with `fetchpatch2`; notably, #257446. unfortunately, the solution we use for github with `?full_index=1` doesn't exist for forgejo as far as we're aware. unless there's some other parameter which achieves the same on forgejo, we think for this to be truly stable we'd need to switch to `fetchpatch` instead of `fetchpatch2` for this one.

*however*, it looks like the gitweb for ffmpeg does not have these problems (since it's used for the other patches in this file), so let's just switch to the gitweb url. i believe it was offline when i originally added this patch, but looks fine now.
