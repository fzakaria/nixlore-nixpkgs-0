From: "savedra1" <savedra1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipse: 1.1.0 -> 1.2.1
Date: Sun, 29 Mar 2026 18:24:45 +0000
Message-ID: <484504.rc3006583862@nixpkgs.nixlore.dev>
In-Reply-To: <484504.rc2868415285@nixpkgs.nixlore.dev>
References: <484504@nixpkgs.nixlore.dev> <484504.rc2868415285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484504#discussion_r3006583862
X-GitHub-Login: savedra1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clipse/package.nix b/pkgs/by-name/cl/clipse/package.nix
> @@ -2,26 +2,59 @@
> [...]
> +    if stdenv.hostPlatform.isDarwin then
> +      [ "darwin" ]
> +    else if enableWayland then
> +      [ "wayland" ]
> +    else if enableX11 then
> +      [ "linux" ]
> +    else
> +      [ ];

Hey @SuperSandro2000 :wave: 

Thanks for your review on this, and my apologies for the long delay in getting back to you. 

I think these suggestions should all now be implemented. One thing to note is that `enableWayland` is accepted for Darwin, so the new assertion will only guard against `enableX11`.  As we can check a Darwin runtime directly with `stdenv.hostPlatform.isDarwin`, I felt there was no need to add a new bool to determine the build tags, as this would introduce more complex logic.

Please let me know if you have any more feedback.
