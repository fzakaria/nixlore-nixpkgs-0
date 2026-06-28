From: "mehdi-sy-h" <mehdi-sy-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluez: A2DP sink profile occasionally not registered for audio output
Date: Sun, 28 Jun 2026 13:11:36 +0000
Message-ID: <536153.c4826202708@nixpkgs.nixlore.dev>
In-Reply-To: <536153@nixpkgs.nixlore.dev>
References: <536153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536153#issuecomment-4826202708
X-GitHub-Login: mehdi-sy-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, for anyone who needs a quick fix for their system, overriding just hardware.bluetooth.package with the patch works for me. Much smaller rebuild than using an overlay.

```nix
hardware.bluetooth = {
  # ...
  package = pkgs.bluez.overrideAttrs (
    finalAttrs: prevAttrs: {
      patches = prevAttrs.patches ++ [
        (pkgs.fetchpatch2 {
          name = "fix-a2dp-sink-priority-regression";
          url = "https://git.kernel.org/pub/scm/bluetooth/bluez.git/patch/?id=066a164a524e4983b850f5659b921cb42f84a0e0";
          hash = "sha256-7n/1Dtoaz0Ll3JL6kDjJGAmu5t04vgYELNMeugHe0Vg=";
        })
      ];
    }
  );
};

```
