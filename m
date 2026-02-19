From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: fix runtime on .NET 8
Date: Thu, 19 Feb 2026 04:58:39 +0000
Message-ID: <491267.rc2825687104@nixpkgs.nixlore.dev>
In-Reply-To: <491267.rc2822552366@nixpkgs.nixlore.dev>
References: <491267@nixpkgs.nixlore.dev> <491267.rc2822552366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491267#discussion_r2825687104
X-GitHub-Login: JamieMagee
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

You're right, the symlinks aren't needed. [The custom resolver][1] handles the suffixed names fine. I was carrying them over from an earlier iteration where the directory layout was different. Removed.

[1]: https://github.com/DvdKhl/AVDump3/blob/master/AVDump3Lib/Misc/Utils.cs
