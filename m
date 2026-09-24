From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libx11: add patch for CVE-2026-88806
Date: Thu, 24 Sep 2026 17:46:46 +0000
Message-ID: <565975.rc4096682745@nixpkgs.nixlore.dev>
In-Reply-To: <565975.patch.646296bcb7d7@nixpkgs.nixlore.dev>
References: <565975@nixpkgs.nixlore.dev> <565975.patch.646296bcb7d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565975#discussion_r4096682745
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libx11/package.nix b/pkgs/by-name/li/libx11/package.nix
> @@ -26,6 +27,14 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-aWBvSFwsB8FO9k91t7sybUhYevM3ldmrPmB8C1+U8Rw=";
>    };
>  
> +  patches = [
> +    # fixes CVE-2026-88806

I'd suggest vendoring the patch locally rather than fetching here, since this is an unmerged commit and can be subject to GC. It's also behind Anubis.

See:
https://github.com/NixOS/nixpkgs/tree/master/pkgs#vendoring-patches
