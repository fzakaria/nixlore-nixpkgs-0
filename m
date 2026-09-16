From: "linusemr618" <linusemr618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.9.0
Date: Wed, 16 Sep 2026 10:37:22 +0000
Message-ID: <557198.rc4025058540@nixpkgs.nixlore.dev>
In-Reply-To: <557198.rc4020955058@nixpkgs.nixlore.dev>
References: <557198@nixpkgs.nixlore.dev> <557198.rc4020955058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557198#discussion_r4025058540
X-GitHub-Login: linusemr618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +  libsecret,
> +  glib,
> +}:
> +let
> +  # Visit https://github.com/ProtonDriveApps/sdk/tags to find the versions.
> +  # The additional bun dependencies can be found in client/js/package.json.
> +  jsVersion = "0.21.0";
> +  bunAddPkgs = "'@xmldom/xmldom@^0.9.10' 'exifreader@^4.39.1'";

So the upstream repo is structured a bit weirdly: it has three different `package.json`, namely in `cli`, `client/js` and `incubating/account/js`. The build process from `cli` requires `bun install` to be run from all three dirs but `cli/packages.json` already covers all dependencies except those two. These two are declared as optionalDependencies in `client/js/package.json` but they are imported anyways so they are necessary for the build to succeed.

Another possibility is to run `bun install` in each directory but this has two caveats:
1. the build process takes much longer for the same result
2. `client/js` has no bun.lock and therefore I had issues keeping the `outputHash` stable
