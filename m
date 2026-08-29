From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbrr: init at 0.4.0
Date: Sat, 29 Aug 2026 09:21:35 +0000
Message-ID: <557438.rc3886141546@nixpkgs.nixlore.dev>
In-Reply-To: <557438.patch.ea9dc6dec0c4@nixpkgs.nixlore.dev>
References: <557438@nixpkgs.nixlore.dev> <557438.patch.ea9dc6dec0c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557438#discussion_r3886141546
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbrr/package.nix b/pkgs/by-name/up/upbrr/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/upbrr \
> +      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
> +  '';
> +
> +  ldflags = [
> +    "-s"

The -s and -w flags are not set in qui and autobrr. There has been some discussion on this: https://github.com/NixOS/nixpkgs/issues/346380. I'm not sure what the latest guideline. I'm sure -w is redundant when -s is set though: https://pkg.go.dev/cmd/link. So either just drop -w or drop both -s and -w.
