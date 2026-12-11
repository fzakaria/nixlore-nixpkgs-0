From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sis: init at 1.0.1
Date: Fri, 11 Dec 2026 09:29:08 +0000
Message-ID: <600240.rc4885786768@nixpkgs.nixlore.dev>
In-Reply-To: <600240.rc4878121126@nixpkgs.nixlore.dev>
References: <600240@nixpkgs.nixlore.dev> <600240.rc4878121126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600240#discussion_r4885786768
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sis/package.nix b/pkgs/by-name/si/sis/package.nix
> @@ -0,0 +1,36 @@
> +{

Adding systemd to the closure here would be wrong to do. From https://discourse.nixos.org/t/psa-systemd-is-becoming-kernel-bound/80676:

> On non-NixOS systems, the most accurate systemd tool is the one of the distro’s system and not ours, we should not push our own client which may be incompatible with the remote distro systemd server.

I believe the answer to how to handle this specific scenario is covered by "The other half of remaining chores: late binding" in https://discourse.nixos.org/t/psa-systemd-is-becoming-kernel-bound/80676#p-273108-the-other-half-of-remaining-chores-late-binding-5. I also don't get the sense that this is something that is actually *happening* in nixpkgs yet.

tl;dr: I think the current implementation is totally fine.
