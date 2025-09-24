From: "ninofaivre" <ninofaivre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/phpfpm: add support for LoadCredential
Date: Wed, 24 Sep 2025 16:24:34 +0000
Message-ID: <442340.c3329766062@nixpkgs.nixlore.dev>
In-Reply-To: <442340@nixpkgs.nixlore.dev>
References: <442340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442340#issuecomment-3329766062
X-GitHub-Login: ninofaivre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> please provide some documentation - i am extremely familiar with both systemd and php on nixos and yet i don't understand exactly what is going on here or how to use it
> 
> given the environment variable naming i would have thought this was using the systemd load credential functionality, but you're taking care of mounts and things like that yourself - this definitely needs docs please 🙇‍♂️

I simplified the solution and added a comment in the bash script, let me now if some things are still unclear/missleading.

The problem I'm trying to solve (which I might have failed to describe properly in my PR) is the following :

phpfpm master process need to be ran as root so the systemd unit User and Group is root. Then phpfpm master process init
php workers which will be under configured user/group. But systemd LoadCredential will load credential for the User/Group of the unit (root in our case), which will prevent pool workers from reading credentials. My exact use case was needing to load OIDC app secret for wordpress oidc plugin.
