From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vrcvideocacher: init at 2026.4.4
Date: Wed, 25 Mar 2026 14:33:38 +0000
Message-ID: <503358.c4127092643@nixpkgs.nixlore.dev>
In-Reply-To: <503358@nixpkgs.nixlore.dev>
References: <503358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503358#issuecomment-4127092643
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like this should do the trick.
```nix
  postFixup = ''
    # Prefer shipping ffmpeg, yt-dlp and deno alongside it.
    wrapProgram $out/bin/VRCVideoCacher \
      --add-flags "--global-path" \
      --prefix PATH : ${
        lib.makeBinPath [
          ffmpeg
          yt-dlp
          deno
        ]
      }
  '';
```
https://github.com/user-attachments/assets/21d24049-c745-404b-b595-200ae9160b2f
