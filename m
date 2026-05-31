From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Sun, 31 May 2026 00:05:39 +0000
Message-ID: <509450.rc3329489968@nixpkgs.nixlore.dev>
In-Reply-To: <509450.patch.4a2b484ec82f@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev> <509450.patch.4a2b484ec82f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3329489968
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/moduleStateRevisions.nix b/nixos/tests/moduleStateRevisions.nix
> @@ -0,0 +1,25 @@
> [...]
> +    evalModuleStateRevisions (lib.setAttrByPath path { enable = true; })
> +    ? "${builtins.concatStringsSep "." path}.stateRevision";
> +in
> +assert evalModuleStateRevisions { } == { };
> +assert testModule [
> +  "services"
> +  "seerr"
> +];

https://github.com/NixOS/nixfmt/issues/206 strikes again. 🙄
