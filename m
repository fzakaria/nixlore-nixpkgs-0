From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chef-cli: 5.6.23 -> 6.1.29
Date: Sat, 25 Apr 2026 02:14:34 +0000
Message-ID: <513120.rc3141146322@nixpkgs.nixlore.dev>
In-Reply-To: <513120@nixpkgs.nixlore.dev>
References: <513120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513120#discussion_r3141146322
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chef-cli/package.nix b/pkgs/by-name/ch/chef-cli/package.nix
> @@ -12,7 +11,7 @@ bundlerApp {
>  
>    exes = [ "chef-cli" ];
>  
> -  passthru.updateScript = bundlerUpdateScript "chef-cli";
> +  passthru.updateScript = ./update.sh;

The existing bundleUpdateScript (pkgs/development/ruby-modules/bundler-update-script/default.nix) resolves whatever the Gemfile specifies, regenerates Gemfile.lock and gemset.nix, and formats the Nix output. This is a common script in use by multiple Ruby packages already. We'd need a very good reason to deviate from an established pattern.
