From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: introduce accountKeyType option, change default keyType to ec384
Date: Sun, 06 Dec 2026 02:06:40 +0000
Message-ID: <597441.rc4814580368@nixpkgs.nixlore.dev>
In-Reply-To: <597441.patch.e1a9b2941216@nixpkgs.nixlore.dev>
References: <597441@nixpkgs.nixlore.dev> <597441.patch.e1a9b2941216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597441#discussion_r4814580368
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -1283,55 +1299,73 @@ in
> [...]
> -          # - Pick a "leader" cert service, which will be in charge of creating the account,
> -          #   and run first (requires + after)
> -          # - Make all other cert services sharing the same account wait for the leader to
> -          #   finish before starting (requiredBy + before).
> -          # Using a target here is fine - account creation is a one time event. Even if
> -          # systemd clean --what=state is used to delete the account, so long as the user
> -          # then runs one of the cert services, there won't be any issues.
> -          accountTargets = lib.mapAttrs' (

So happy to drop this 🙏
