From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Mon, 01 Jun 2026 09:36:19 +0000
Message-ID: <490985.c4591328795@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#issuecomment-4591328795
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your extensive review, feedback is very welcome, though i'm not sure I get what changes you would like to see with https://github.com/NixOS/nixpkgs/pull/490985#issuecomment-4580935010. Which options need to have an off switch here? What internal logic are we hiding in the source code? What would you rather see us expose/hide?

> If services.traefik.routing.files are declared, routing.dir is not set, and routing.settings is, automatically merge contents of files.settings into routing.settings. Modules can declare enableTraefik options as routing.files, and it will work with either routing.files or routing.settings

i'm in favor of this option. giving consumers freedom is the way to go here. though, now that i think about it, it might be better to just remove one of the options. Traefik is already fairly complicated, and if we're going to merge them behind the scenes anyway, we might as well just explicitly merge them. 

> If you prefer I can just make the changes myself and contribute to the PR directly/give you the code so you can make the commit yourself

Feel free to make changes in any way you see fit! We can always do some git magic to make it pretty again.
