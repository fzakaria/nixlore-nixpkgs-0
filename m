From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snapraid: 14.2 -> 14.3
Date: Mon, 20 Apr 2026 05:54:31 +0000
Message-ID: <511511.rc3108538621@nixpkgs.nixlore.dev>
In-Reply-To: <511511.rc3107911432@nixpkgs.nixlore.dev>
References: <511511@nixpkgs.nixlore.dev> <511511.rc3107911432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511511#discussion_r3108538621
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snapraid/package.nix b/pkgs/by-name/sn/snapraid/package.nix
> @@ -35,6 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    meta = {
>      homepage = "http://www.snapraid.it/";
> +    downloadPage = "https://github.com/amadvance/snapraid/releases";
> +    changelog = "https://github.com/amadvance/snapraid/blob/v${finalAttrs.version}/HISTORY";
>      description = "Backup program for disk arrays";
>      license = lib.licenses.gpl3;

@booxter you are right, according to the LICENSE file it is gpl3+ but it contains vendored libraries: https://github.com/amadvance/snapraid?tab=License-1-ov-file `licenses.gpl3Plus` however would be more correct than what is set now. 
Update: the gpl3 tag most likely came from https://www.snapraid.it/download where it states 
> SnapRAID is a [Free Software](http://en.wikipedia.org/wiki/Free_Software) application released with the [GPLv3 license](http://www.gnu.org/licenses/quick-guide-gplv3.html)

the same goes for https://www.snapraid.it/faq . under archlinux however only GPL3 is installed as license.

The change from gpl3 (header) to gpl3+ (spdx identifier) came 3 weeks ago with https://github.com/amadvance/snapraid/commit/60269a1236d646d2805553b95860a47a3655b68d
