From: "blenheimears" <blenheimears@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_ffmpeg_8.1.1_=E2=86=92_8.1.2_(Security_upda?= =?utf-8?q?te;_fixes_CVE-2026-8461)?=
Date: Tue, 30 Jun 2026 13:01:58 +0000
Message-ID: <536559.c4843749789@nixpkgs.nixlore.dev>
In-Reply-To: <536559@nixpkgs.nixlore.dev>
References: <536559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536559#issuecomment-4843749789
X-GitHub-Login: blenheimears
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still not available in released NixOS updates. In the meantime you can put something like this in your configuration.nix to mitigate the issue:

  nixpkgs.overlays = [
    (self: super: {
      ffmpeg = super.ffmpeg.overrideAttrs (old: {
        configureFlags = old.configureFlags or [] ++ [
          "--disable-decoder=magicyuv"
        ];
      });
    })
  ];

Do the same for ffmpeg-full, ffmpeg-headless, or other ffmpeg packages you may be using.
