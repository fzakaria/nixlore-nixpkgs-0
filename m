From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc4: init at 3.0.24-unstable-2026-10-07
Date: Fri, 09 Oct 2026 10:09:42 +0000
Message-ID: <558714.rc4228987938@nixpkgs.nixlore.dev>
In-Reply-To: <558714.patch.f197dd824fd0@nixpkgs.nixlore.dev>
References: <558714@nixpkgs.nixlore.dev> <558714.patch.f197dd824fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558714#discussion_r4228987938
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc4/package.nix b/pkgs/by-name/vl/vlc4/package.nix
> @@ -0,0 +1,533 @@
> [...]
> +    videoSize=$(stat -c %s "$testDir/playback.y4m")
> +    test "$(((videoSize - headerSize) % (frameSize + 6)))" -eq 0
> +
> +    # Allow up to two AAC frames of padding after one second of mono s16 audio
> +    audioSize=$(stat -c %s "$testDir/playback.pcm")
> +    test "$audioSize" -ge $((44100 * 2))
> +    test "$audioSize" -le $(((44100 + 2 * 1024) * 2))
> +    test "$((audioSize % 2))" -eq 0

I'm wondering about the ergonomics around these tests.
The `cmp` is fine as it prints when the files differ, but `test` usually fails without printing anything. Is the stdenv traceback enough to locate which test failed, or is a test failure opaque? Would it make sense to enable `set -v` or `set -x` here?
