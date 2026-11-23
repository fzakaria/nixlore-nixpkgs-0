From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/drupal: passthru tests failure, settings.php isn't writeable
Date: Mon, 23 Nov 2026 01:00:06 +0000
Message-ID: <591849.c7088797321@nixpkgs.nixlore.dev>
In-Reply-To: <591849@nixpkgs.nixlore.dev>
References: <591849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591849#issuecomment-7088797321
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to put some time into this. I'm kinda annoyed at just how fragile this whole setup is and how much copying into and out of the nix store has to happen just to get this to all work. I kinda want the module to work differently and have wayyyy less opinions about where stuff goes-- like it should just copy down Drupal's file structure _once ever_, and symlink the built vendor and provided core from your target repo, and nothing else, that way the rest of the file system is always mutable except for the upstream stuff. This is closer to how drupal expects to be installed and we'll have less issues like this in the future.

Edit: ugh... but then how will we keep the local module / themes / libraries in sync with the upstream package. Plus composer wants to be able to have total control over every part of the files system at all times. What a mess.
