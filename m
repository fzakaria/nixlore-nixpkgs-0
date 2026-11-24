From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ltspice
Date: Tue, 24 Nov 2026 18:48:49 +0000
Message-ID: <592355.c7141187749@nixpkgs.nixlore.dev>
In-Reply-To: <592355@nixpkgs.nixlore.dev>
References: <592355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592355#issuecomment-7141187749
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the fix is in https://github.com/NixOS/nixpkgs/pull/582240
till the backport reaches stable you could add this overlay to fix the build
```
    nixpkgs.overlays = [
      (prev: final: {
        msitools = final.msitools.overrideAttrs {
          patches = [
            # Cherry-picked from upstream to fix test failure. Drop for ver >= 0.106
            (prev.fetchpatch2 {
              name = "libmsi-open-0-byte-streams-with-libgsf-1.14.59.patch";
              url = "https://gitlab.gnome.org/GNOME/msitools/-/commit/fc2daea77a1186a946304c930727223333266a1b.patch?full_index=1";
              hash = "sha256-SomD7V5pb8Ai9io7FLS7W3MnqsRxMsPwLlNVBwmgerY=";
            })
          ];
        };
      })
    ];
```
