From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update on 2026-05-24
Date: Sun, 24 May 2026 16:04:28 +0000
Message-ID: <523651.rc3294928758@nixpkgs.nixlore.dev>
In-Reply-To: <523651@nixpkgs.nixlore.dev>
References: <523651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523651#discussion_r3294928758
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1946,16 +1946,12 @@ assertNoAdditions {
> [...]
>      {
>        dependencies = [ kulala-http-grammar ];
> -      buildInputs = [ curl ];
> -
> -      postPatch = ''
> -        substituteInPlace lua/kulala/config/defaults.lua \
> -          --replace-fail 'curl_path = "curl"' 'curl_path = "${lib.getExe curl}"'
> -      '';

Looks like they moved all logic to https://github.com/mistweaverco/kulala-core, which is downloaded automatically on startup. Makes me wonder if we should package kulala-core (anyway, out of scope for this PR)
