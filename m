From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Thu, 23 Apr 2026 17:56:45 +0000
Message-ID: <479368.c4306622312@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-4306622312
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Someone let me know if any of this is incorrect, I didn't fancy going back through the 150 comments of this pull so I'm going off my memory, which is often flawed :).

I like how you summarized the options 1, 2, and 3 to add more structure to this conversation.

I want to add the following as well:

- option 4) @ItsLiyua is suggesting the following [here](https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-4061786259):

  > In my opinion downloading the launcher at runtime would be fine as well. It'll update the game impurely anyway and the devices that have hytale installed are usually not the ones that need to be 100% reproducible

  This could also be a solution that would be very differently. This would be a hytale-launcher-launcher in a way, downloading the launcher at runtime and then starting it. This would not do any hash verification during built-time.

  @ItsLiyua's [comment](https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-4061786259) has 5 :+1: and 0 :-1: as of the time this message was posted.
  However, @jjsuperpower suggested this idea earlier and as of now that [comment](https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3775856630) has 0 :+1: and 9 :-1:.
  To me that sounds like it might be a compromise that is not wanted, but better than having no option.

  How the at runtime downloaded `hytale-launcher` is trusted is to be defined. E.g. by trusting `cacert` and the domain name offering the download or maybe the certificate is presented to the user and the user is making the choice. Additionally the hash of the last known launcher could be added to the package for skipping runtime validation if it is the same launcher; see [this comment](https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-4063275073).

- option 5) I (@liquidnya) am suggesting the following [here]():
  >  [...] That way the hytale-launcher package would work out of the box and is not dependent on when it is build, while still allowing users to add the launcher during build (they could even override the src and add the launcher from a folder on their system to bootstrap the launcher).
  
  This option basically gives users the possibility to create their own `hytale-launcher` package and they provide the launcher executable and they manage it themselves. For example `pkgs.mkHytaleLauncher { src = ./some/folder/hytale-launcher }`. However, they would need to make sure to not commit the launcher into their repositories.
  This way an older configuration could still build.
  
  Furthermore, the package could provide tools (bash scripts) to update the hytale-launcher easily.

Option 4 could be implemented on its own.
Option 5 could be implemented on its own, added to any other options or it could just be `pkgs.hytale-launcher.overrideAttrs { src = ./some/folder/hytale-launcher; }` anyways, but with better tooling support for that use-case.
