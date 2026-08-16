From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/polkit: add `packages` option
Date: Sun, 16 Aug 2026 12:28:36 +0000
Message-ID: <481862.rc3791742376@nixpkgs.nixlore.dev>
In-Reply-To: <481862.patch.8615daad62ea@nixpkgs.nixlore.dev>
References: <481862@nixpkgs.nixlore.dev> <481862.patch.8615daad62ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481862#discussion_r3791742376
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
> @@ -162,16 +184,29 @@ in
>      # The polkit daemon reads action/rule files
>      environment.pathsToLink = [ "/share/polkit-1" ];

i wonder, if the goal is for `security.polkit.packages` to do the polkit stuff via `linkFarm`, do we actually still need this? Removing this will likely make a bunch of stuff explode, but maybe we can warn for packages that aren't in polkit packages if they expose a share/polkit-1? Then i'd not be sure how we'd "accept" it and silence the warnign in places where we wouldn't want to add the polkit rules...
