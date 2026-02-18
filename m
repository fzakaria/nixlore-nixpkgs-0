From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: fix runtime on .NET 8
Date: Wed, 18 Feb 2026 14:09:19 +0000
Message-ID: <491267.rc2822552366@nixpkgs.nixlore.dev>
In-Reply-To: <491267.patch.3b97e45b81a0@nixpkgs.nixlore.dev>
References: <491267@nixpkgs.nixlore.dev> <491267.patch.3b97e45b81a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491267#discussion_r2822552366
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avdump3/package.nix b/pkgs/by-name/av/avdump3/package.nix
> @@ -17,21 +19,38 @@ stdenv.mkDerivation {
> [...]
> +    # The app targets net6.0, which is EOL. Allow roll-forward to whatever
> +    # major version dotnet-runtime provides.
> +    substituteInPlace $out/share/avdump3/AVDump3CL.runtimeconfig.json \
> +      --replace-fail '"framework"' '"rollForward": "major", "framework"'
> +
> +    # Create symlinks for native libraries so .NET's DllImport can find them
> +    ln -s $out/share/avdump3/AVDump3NativeLib-x64.so $out/share/avdump3/AVDump3NativeLib.so
> +    ln -s $out/share/avdump3/MediaInfo-x64.so $out/share/avdump3/MediaInfo.so

Why is this needed? Isn't the code made to search for it with the suffix?
Can't we keep only one of the versions of it instead of one with and without the suffix?
