From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: fix runtime on .NET 8
Date: Thu, 19 Feb 2026 05:01:14 +0000
Message-ID: <491267.rc2825692538@nixpkgs.nixlore.dev>
In-Reply-To: <491267.rc2822517706@nixpkgs.nixlore.dev>
References: <491267@nixpkgs.nixlore.dev> <491267.rc2822517706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491267#discussion_r2825692538
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avdump3/package.nix b/pkgs/by-name/av/avdump3/package.nix
> @@ -17,21 +19,38 @@ stdenv.mkDerivation {
> [...]
> -    exec ${dotnet-runtime}/bin/dotnet $out/share/avdump3/AVDump3CL.dll "\$@"
> -    EOF
> -    chmod +x $out/bin/avdump3
> +
> +    # The app targets net6.0, which is EOL. Allow roll-forward to whatever
> +    # major version dotnet-runtime provides.
> +    substituteInPlace $out/share/avdump3/AVDump3CL.runtimeconfig.json \
> +      --replace-fail '"framework"' '"rollForward": "major", "framework"'

Good call, switched to `jq '.runtimeOptions.rollForward = "major"'`. Cleaner than string replacement on JSON.
