From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Mon, 16 Feb 2026 10:31:28 +0000
Message-ID: <490985.c3907685429@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#issuecomment-3907685429
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TheRealGramdalf @SigmaSquadron @adamcstephens  continuing the conversation in https://github.com/NixOS/nixpkgs/pull/490814, 
the `ExecStartPre` was not working. `useEnvSubst` was default `true`, which means the `finalStaticConf` file defaulted to `/run/traefik/config.json`. I believe this file was supposed to be created by the `ExecStartPre` using `envsubst` and `>`, but was not.  This lead to traefik being run with default static conf, while printing the whole true static conf to the logs, which only made it look like it was being used.

My preference goes toward removing the `useEnvSubst` logic, since traefik as a module is already quite complicated. I think less is more here, as we already provide a way to securely use secrets via `environmentFiles`. 

I have tested extensively, especially in regards to [Fernando's changes here](https://github.com/NixOS/nixpkgs/pull/482512/changes#diff-023d14a18ce025c19e53d56dbf4a5f5ccb5d8e82676905b55cf31ffe385b5ac4R434-R444). They work as expected, but are also needlessly complex. 
I don't think we need to add extra options to ensure people can run traefik with an explicit singular configuration that secretly translates to the same result as the other options. I am all for simplifying here as well.
