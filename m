From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lixPackageSets.lix_2_9{1,2}: drop
Date: Thu, 11 Sep 2025 11:09:07 +0000
Message-ID: <426260.rc2340218939@nixpkgs.nixlore.dev>
In-Reply-To: <426260.patch.db848140ebc7@nixpkgs.nixlore.dev>
References: <426260@nixpkgs.nixlore.dev> <426260.patch.db848140ebc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426260#discussion_r2340218939
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -187,6 +192,12 @@ lib.makeExtensible (self: {
>    latest = self.lix_2_93;
>    stable = self.lix_2_93;
>  
> +  # Removed versions.
> +  # When removing a version, add an alias with a date attached to it so we can clean it up after a while.
> +  lix_2_90 = throw (removedMessage "2.90"); # added in 2025-09-11
> +  lix_2_91 = throw (removedMessage "2.91"); # added in 2025-09-11
> +  lix_2_92 = throw (removedMessage "2.92"); # added in 2025-09-11

Everything that throws or warns *must* be behind `config.allowAliases`.
