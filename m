From: "joshbuker" <joshbuker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.pop-shell: 1.2.0-unstable-2025-10-01 -> 1.2.0-unstable-2026-03-31
Date: Sun, 31 May 2026 21:22:05 +0000
Message-ID: <506387.c4588139177@nixpkgs.nixlore.dev>
In-Reply-To: <506387@nixpkgs.nixlore.dev>
References: <506387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506387#issuecomment-4588139177
X-GitHub-Login: joshbuker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to pull this patch in as we wait for it to be merged?

Edit: Figured it out:

```nix
{
  nixpkgs.overlays = [
    # GNOME 50 patch while waiting for PR #506387 to be merged
    (final: prev: {
      gnomeExtensions =
        prev.gnomeExtensions // {
          pop-shell =
            prev.gnomeExtensions.pop-shell.overrideAttrs (_: {
              version = "1.2.0-unstable-2026-03-31";

              src = prev.fetchFromGitHub {
                owner = "pop-os";
                repo = "shell";
                rev = "7898b65c20735057faf0797f8ed056704ca55f0d";
                hash = "sha256-MmHoOxymo0QSRbRcSbFiv82+QWAwIwXwg/wyGQGVYiI=";
              };
            });
        };
    })
  ];
}

```
