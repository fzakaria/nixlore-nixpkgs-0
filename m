From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Sat, 17 Jan 2026 00:04:28 +0000
Message-ID: <458881.rc2700368450@nixpkgs.nixlore.dev>
In-Reply-To: <458881.rc2682646739@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.rc2682646739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r2700368450
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-advisory-db/package.nix b/pkgs/by-name/ru/rust-advisory-db/package.nix
> @@ -0,0 +1,19 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +}:
> +fetchFromGitHub {
> +  pname = "rust-advisory-db";

I am aware of crate-holes, but:

1. Having something out of tree makes it not likely to be used
2. It currently doesn't work. That is why I made this.

We need some machinery starting somewhere, and making it immediately block builds would be a major change. 

> At the very least we'll want a sensible policy around DB updates to reduce builder churn. 

Of course. This PR does not address this, it is just getting the basic machinery setup so it is even possible to do. Which it currently is not.

> I have concerns with how often we'll end up rebuilding rust projects & those which depend on them.

We already update them every compiler cycle, which is every 6 weeks. Even if we update the DB the same time as the compiler it is much better than the status quo. I do not see this as a real problem.
