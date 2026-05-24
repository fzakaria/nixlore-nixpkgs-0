From: "ttamttam" <ttamttam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: bun segfaults in wsl2
Date: Sun, 24 May 2026 11:56:01 +0000
Message-ID: <520383.c4528507273@nixpkgs.nixlore.dev>
In-Reply-To: <520383@nixpkgs.nixlore.dev>
References: <520383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520383#issuecomment-4528507273
X-GitHub-Login: ttamttam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello.

- changed the title, following @superherointj’s suggestion (thanks)
- Of course, reproduced today when using `nixpkgs-unstable https://channels.nixos.org/nixos-unstable`
- Pinned the last working version until the bun issue is solved:

  ```
  let pinned_for_opencode = import (
    fetchTarball {
      url = "https://github.com/NixOS/nixpkgs/archive/1b31087ac11ac1d2634ed938dd4761a917288938.tar.gz";
      sha256 = "0zhnqvkl1qw8apxx20g1p2qhbph6q37qgggnp3zqcp9i4hknaymd";
    }) {}; in


    …


   environment.systemPackages = with pkgs; [
     …
     (pinned_for_opencode.opencode)
     …
   ];

   ```
   
   ```
  $ opencode --version
  1.14.33
   ```
