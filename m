From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magpie: init at 0.1.1290
Date: Wed, 21 Oct 2026 09:10:58 +0000
Message-ID: <575839.c6312335452@nixpkgs.nixlore.dev>
In-Reply-To: <575839@nixpkgs.nixlore.dev>
References: <575839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575839#issuecomment-6312335452
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I maintain magpie out of tree (0.1.1307, on a COSMIC Wayland session); the diff against its
base is here:
https://github.com/mtul0729/nixpkgs/compare/09063bd1f2b36fd9fd793c36dfade7bd40a93dfc...66487133f52972cca604624d910bf1c671425977

Two things from running it:

1. `nix-update-script` needs a version regex — the tag list mixes in a non-version tag
   (`pf-v1`), so `nix-update` can pick that as the latest release:

       passthru.updateScript = nix-update-script {
         extraArgs = [ "--version-regex" "v([0-9.]+)" ];
       };

2. I'd drop the `gtk3` tag. In upstream's Makefile it is a compatibility switch for older
   distros, which does not apply here — nixpkgs carries GTK 4 and WebKitGTK 6 either way —
   and under a COSMIC Wayland session the gtk3 build renders only the top strip of the window
   with the rest black; neither WEBKIT_DISABLE_DMABUF_RENDERER=1 nor
   WEBKIT_DISABLE_COMPOSITING_MODE=1 helps. Wails' default (no gtk3 tag) renders fine there.
   Happy to test either variant on COSMIC if that is useful.

Prepared with CodeBuddy Code 2.171.0 (model auto/hy4-preview); reviewed before posting.
