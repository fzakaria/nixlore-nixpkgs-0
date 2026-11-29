From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno{,-cli}: 4.3.0 -> 4.4.0
Date: Sun, 29 Nov 2026 12:22:50 +0000
Message-ID: <592660.rc4731359443@nixpkgs.nixlore.dev>
In-Reply-To: <592660.patch.3e63cec589b0@nixpkgs.nixlore.dev>
References: <592660@nixpkgs.nixlore.dev> <592660.patch.3e63cec589b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592660#discussion_r4731359443
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruno-cli/package.nix b/pkgs/by-name/br/bruno-cli/package.nix
> @@ -63,6 +63,7 @@ buildNpmPackage {
>      npm run build --workspace=packages/bruno-converters
>      npm run build --workspace=packages/bruno-query
>      npm run build --workspace=packages/bruno-filestore
> +    npm run build --workspace=packages/bruno-io

Should the new workspace only be built for the CLI? I'd follow their lead on this most likely and if the workspace is built for the UI target in their tooling then we should build it too -- it may get used in a way that your testing didn't happen to hit.
