From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alvr: use ffmpeg_6 with patches from alvr source
Date: Tue, 09 Jun 2026 08:23:42 +0000
Message-ID: <508407.rc3379007998@nixpkgs.nixlore.dev>
In-Reply-To: <508407.patch.a15689bc0d0c@nixpkgs.nixlore.dev>
References: <508407@nixpkgs.nixlore.dev> <508407.patch.a15689bc0d0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508407#discussion_r3379007998
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alvr/ffmpeg.nix b/pkgs/by-name/al/alvr/ffmpeg.nix
> @@ -0,0 +1,25 @@
> [...]
> +  withPodDoc = false;
> +  withTxtDoc = false;
> +  withDocumentation = false;
> +}).overrideAttrs
> +  (old: {
> +    patches =
> +      (lib.filter (p: !(lib.hasSuffix "texinfo-7.1.patch" (baseNameOf (toString p)))) old.patches)
> +      ++ lib.filesystem.listFilesRecursive ./ffmpeg-patches;

These are a lot of patches, please add a comment to explain where they come from :)
