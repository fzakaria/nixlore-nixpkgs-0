From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] nixos/wivrn: remove defaultRuntime
Date: Wed, 01 Apr 2026 18:04:21 +0000
Message-ID: <503774.rc3023731553@nixpkgs.nixlore.dev>
In-Reply-To: <503774.patch.a4754ab4c3f0@nixpkgs.nixlore.dev>
References: <503774@nixpkgs.nixlore.dev> <503774.patch.a4754ab4c3f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503774#discussion_r3023731553
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
> @@ -80,14 +80,6 @@ in
>  
>        openFirewall = mkEnableOption "the default ports in the firewall for the WiVRn server";
>  
> -      defaultRuntime = mkEnableOption ''

There should be a `mkRemovedOptionModule` call at the top of the file to print an eval warning on calling this option. See nixos/modules/programs/oblogout.nix for an example of the code to use, or just copy from #505760.
